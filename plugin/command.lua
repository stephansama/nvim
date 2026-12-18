vim.pack.add({ { src = "https://github.com/rachartier/tiny-cmdline.nvim" } })

require("vim._core.ui2").enable({
	enable = true,
	msg = {
		-- Options related to the message module.
		---@type 'cmd'|'msg' Default message target, either in the
		---cmdline or in a separate ephemeral message window.
		---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
		---or table mapping |ui-messages| kinds and triggers to a target.
		targets = "cmd",
		dialog = { height = 0.5 },
		messageopt = {
			timeout = 4000,
			maxHeight = 0.5,
		},
		msg = { height = 0.5 }, -- Maximum height.
		pager = { height = 0.5 }, -- Maximum height.
	},
})

require("tiny-cmdline").setup({
	position = {
		x = "50%", -- horizontal: "0%" = left, "50%" = center, "100%" = right
		y = "25%", -- vertical:   "0%" = top,  "50%" = center, "100%" = bottom
	},
	border = nil,
	-- Cmdline types rendered at the bottom of the screen instead of centered
	-- "/" and "?" (search) are kept native by default
	native_types = {},
})
