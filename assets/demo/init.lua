-- Minimal Neovim config for the demo recording (assets/demo.tape).
-- Nothing here changes plugin behaviour: the only hangar setting is the
-- adapter `cmd` override that points the real claude_code adapter at the
-- scripted stub in assets/demo/fake-claude.

local root = assert(os.getenv("HANGAR_DEMO_ROOT"), "source assets/demo/seed-repo.sh first")
vim.opt.runtimepath:prepend(root)

-- recording hygiene
vim.opt.swapfile = false
vim.opt.shadafile = "NONE"
vim.opt.number = false
vim.opt.shortmess:append("I") -- no intro splash
vim.opt.laststatus = 0
vim.opt.ruler = false
vim.opt.showmode = false
vim.opt.fillchars = { eob = " " }
vim.opt.termguicolors = true
-- catppuccin ships with Neovim 0.12 (vim/colorschemes); 0.10 does not have it
if not pcall(vim.cmd.colorscheme, "catppuccin") then
  vim.cmd.colorscheme("habamax")
end

-- statusline: file on the left, live fleet counts and position on the right.
-- hangar.status() is the plugin's own statusline component, cached per redraw.
_G.HangarDemoFleet = function()
  local counts = require("hangar").status()
  return counts ~= "" and counts .. "  " or ""
end
vim.opt.laststatus = 2
vim.opt.statusline = " %f %m %= %{v:lua.HangarDemoFleet()}%l:%c  %p%% "

require("hangar").setup({
  adapters = { claude_code = { cmd = root .. "/assets/demo/fake-claude" } },
})
