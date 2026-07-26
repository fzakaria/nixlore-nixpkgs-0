From: "arduinohatesme" <arduinohatesme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: fails to use Lua treesitter grammar
Date: Sun, 26 Jul 2026 01:32:32 +0000
Message-ID: <545818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545818
X-GitHub-Login: arduinohatesme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I try to use pkgs.tree-sitter-grammars.tree-sitter-lua with neovim 0.12.4, I get an error that complains about `Invalid field name "operator"`. I've included the traceback below.
```
Vim(runtime):E5113: Lua chunk: ....4/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:279: ...d-0.12.4/share/nvim/runtime/lua/vim/treesitter/query.lua:374: Query error at 74:3. Invalid field name "operator":
  operator: _ @operator)
```
It may be a version mismatch, but that is about the extent of my knowledge, since I'm not an expert by any measure.

### Steps to reproduce

1. Install pkgs.neovim and pkgs.tree-sitter-grammars.tree-sitter-lua from nixpkgs unstable 26.11.
2. Hook up neovim to use the lua parser.
3. Open neovim with bufferline.nvim and emmylua_ls.
4. Use bufferline.nvim to open multiple files.
5. See the error message (below)

### Expected behaviour

The Lua grammar should be able to hook into neovim, like the TS, JSON, TOML, and Python ones I've tested myself.

### Screenshots

_No response_

### Relevant log output
```console
Lua :command callback: ...re/nvim/lazy/bufferline.nvim/lua/bufferline/commands.lua:25: BufReadPost Autocommands for "*": Vim(append):Lua callback: ...-neovim-unwrapped-0.12.4/share/nvim/runtime/filetype.lua:28: BufReadPost Autocommands for "*"..FileType Autocommands for "*"..function <SNR>1_LoadFTPlugin[20]..script /nix/store/0gycnvii4znqgffqa5mdh4xjcs6mr93b-neovim-unwrapped-0.12.4/share/nvim/runtime/ftplugin/lua.lua: Vim(runtime):E5113: Lua chunk: ....4/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:279: ...d-0.12.4/share/nvim/runtime/lua/vim/treesitter/query.lua:374: Query error at 74:3. Invalid field name "operator":
  operator: _ @operator)
  ^

stack traceback:
	[C]: in function 'error'
	....4/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:279: in function 'get_query'
	....4/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:109: in function 'set_conceal_lines'
	....4/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:157: in function 'new'
	...wrapped-0.12.4/share/nvim/runtime/lua/vim/treesitter.lua:461: in function 'start'
	...vim-unwrapped-0.12.4/share/nvim/runtime/ftplugin/lua.lua:2: in main chunk
	[C]: in function 'nvim_cmd'
	...-neovim-unwrapped-0.12.4/share/nvim/runtime/filetype.lua:28: in function <...-neovim-unwrapped-0.12.4/share/nvim/runtime/filetype.lua:27>
	[C]: in function 'pcall'
	vim/_core/shared:1648: in function <vim/_core/shared:1628>
	[C]: in function '_with'
	...-neovim-unwrapped-0.12.4/share/nvim/runtime/filetype.lua:27: in function <...-neovim-unwrapped-0.12.4/share/nvim/runtime/filetype.lua:10>
	[C]: in function 'nvim_set_current_buf'
	...re/nvim/lazy/bufferline.nvim/lua/bufferline/commands.lua:25: in function 'open_element'
	...re/nvim/lazy/bufferline.nvim/lua/bufferline/commands.lua:216: in function 'cycle'
	...local/share/nvim/lazy/bufferline.nvim/lua/bufferline.lua:161: in function <...local/share/nvim/lazy/bufferline.nvim/lua/bufferline.lua:161>
stack traceback:
	[C]: in function '_with'
	...-neovim-unwrapped-0.12.4/share/nvim/runtime/filetype.lua:27: in function <...-neovim-unwrapped-0.12.4/share/nvim/runtime/filetype.lua:10>
	[C]: in function 'nvim_set_current_buf'
	...re/nvim/lazy/bufferline.nvim/lua/bufferline/commands.lua:25: in function 'open_element'
	...re/nvim/lazy/bufferline.nvim/lua/bufferline/commands.lua:216: in function 'cycle'
	...local/share/nvim/lazy/bufferline.nvim/lua/bufferline.lua:161: in function <...local/share/nvim/lazy/bufferline.nvim/lua/bufferline.lua:161>
stack traceback:
	[C]: in function 'nvim_set_current_buf'
	...re/nvim/lazy/bufferline.nvim/lua/bufferline/commands.lua:25: in function 'open_element'
	...re/nvim/lazy/bufferline.nvim/lua/bufferline/commands.lua:216: in function 'cycle'
	...local/share/nvim/lazy/bufferline.nvim/lua/bufferline.lua:161: in function <...local/share/nvim/lazy/bufferline.nvim/lua/bufferline.lua:161>
```
### Additional context

I use a rather hacky setup which symlinks the nix store path into my nvim config to use the parsers. This may be what causes the problem, but I think it isn't because the TS, JSON, TOML, and Python ones are all done the same way and all work. This may be an issue with tree-sitter-grammars and thus would be out of scope for neovim maintainers. If so, please tell me and I will take appropriate action to notify them instead.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/llgwlxshmy0ifvxh7f8wq53vk5x7vd13-source`

### Notify maintainers

@GaetanLepage @PerchunPak @khaneliman @mrcjkb
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545818
