From: "archie-judd" <archie-judd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.neotest: neotest cannot find treesitter parsers after treesitter master -> main update
Date: Mon, 12 Jan 2026 12:49:18 +0000
Message-ID: <479333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479333
X-GitHub-Login: archie-judd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Neotest on unstable cannot find tests, because it is unable to load treesitter parsers.

This is likely an issue resulting from neovim treesitter master -> main rewrite.

The log output (attached below) suggests that the subprocess can't find neotest parsers. I wonder if the subprocess has the RTP it needs to find them.

For what it's worth, if I use [this overlay](https://github.com/iofq/nvim-treesitter-main), neotest works, but I shouldn't need to rely on this now the nvim-treesitter has switched to main branch in nixpkgs.

### Steps to reproduce

- From a neovim config with the following installed from unstable: `nvim-treesitter`, `neotest` and `neotest-python`:
```nix
  plugins = [
    (pkgs-unstable.vimPlugins.nvim-treesitter.withPlugins (p: [ p.python ]))
    pkgs-unstable.vimPlugins.neotest
    pkgs-unstable.vimPlugins.neotest-python
  ];
```
- Attempt to run tests in a python test file.
- "No tests found" will be printed.

I have tried this with vitest too, so I don't think it is a python adapter issue.

### Expected behaviour

The tests should run (as they did before the treesitter master -> main update)

### Screenshots

_No response_

### Relevant log output
```console
From neotest.log:


ERROR | 2026-01-12T12:40:07Z+0000 | ...NeovimPackages/start/neotest/lua/neotest/client/init.lua:309 | Couldn't find positions in path <path-to-test-file>.py ...pack/myNeovimPackages/start/nvim-nio/lua/nio/control.lua:145: ...5/share/nvim/runtime/lua/vim/treesitter/languagetree.lua:125: No parser for language "python"
stack traceback:
	[C]: in function 'assert'
	...5/share/nvim/runtime/lua/vim/treesitter/languagetree.lua:125: in function 'get_string_parser'
	...ckages/start/neotest/lua/neotest/lib/treesitter/init.lua:117: in function 'get_parse_root'
	...ckages/start/neotest/lua/neotest/lib/treesitter/init.lua:153: in function 'parse_positions_from_string'
	...ckages/start/neotest/lua/neotest/lib/treesitter/init.lua:200: in function 'func'
	...vimPackages/start/neotest/lua/neotest/lib/subprocess.lua:197: in function <...vimPackages/start/neotest/lua/neotest/lib/subprocess.lua:196>
	[C]: in function 'xpcall'
	...vimPackages/start/neotest/lua/neotest/lib/subprocess.lua:196: in function <...vimPackages/start/neotest/lua/neotest/lib/subprocess.lua:195>
stack traceback:
	[C]: in function 'error'
	...pack/myNeovimPackages/start/nvim-nio/lua/nio/control.lua:145: in function 'call'
	...ckages/start/neotest/lua/neotest/lib/treesitter/init.lua:182: in function 'parse_positions'
	...ages/start/neotest-python/lua/neotest-python/adapter.lua:68: in function 'discover_positions'
	...NeovimPackages/start/neotest/lua/neotest/client/init.lua:300: in function <...NeovimPackages/start/neotest/lua/neotest/client/init.lua:264>
	[C]: in function 'xpcall'
	...NeovimPackages/start/neotest/lua/neotest/client/init.lua:264: in function '_update_positions'
	...NeovimPackages/start/neotest/lua/neotest/client/init.lua:317: in function <...NeovimPackages/start/neotest/lua/neotest/client/init.lua:315>
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260103.30a3c51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479333
