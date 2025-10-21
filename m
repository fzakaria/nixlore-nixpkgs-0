From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.rust-tools-nvim: deprecated by upstream (will be broken with nvim-lspconfig v3)
Date: Tue, 21 Oct 2025 11:15:40 +0000
Message-ID: <454172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454172
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Using the rust-tools-nvim plugin will currently generate the following warning:
```
The `require('lspconfig')` "framework" is deprecated, use vim.lsp.config (see :help lspconfig-nvim-0.11) instead.                                         
Feature will be removed in nvim-lspconfig v3.0.0  
```
The plugin itself is [archived by upstream](https://github.com/simrat39/rust-tools.nvim), they recommend switching to [rustaceanvim](https://github.com/mrcjkb/rustaceanvim). As explained in the warning, using the plugin will probably break as soon as nvim-lspconfig v3 is released.

### Steps to reproduce

Include `vimPlugins.rust-tools-nvim` in your nvim configuration and run its setup function, something like this:
```
local rt = require("rust-tools")

rt.setup({
  server = {
    -- ...
  },
})
```
### Expected behaviour

There should probably be a derivation warning that rust-tools-nvim will soon be broken.

### Screenshots

_No response_

### Relevant log output
```console
2025-10-21T12:53:43  WARN The `require('lspconfig')` "framework" is deprecated, use vim.lsp.config (see :help lspconfig-nvim-0.11) instead.                                        
Feature will be removed in nvim-lspconfig v3.0.0                                                                                                                                             
2025-10-21T12:53:43  WARN stack traceback:                                                                                                                                                  
        .../myNeovimPackages/start/nvim-lspconfig/lua/lspconfig.lua:81: in function '__index'                                                                                                
        ...vimPackages/start/rust-tools.nvim/lua/rust-tools/lsp.lua:170: in function 'setup_lsp'                                                                                             
        ...vimPackages/start/rust-tools.nvim/lua/rust-tools/lsp.lua:236: in function 'setup'                                                                                                 
        ...imPackages/start/rust-tools.nvim/lua/rust-tools/init.lua:121: in function 'setup'                                                                                                 
        <path to config file where I call setup>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <snip/redacted>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zxl9ivn2v7xcrzlf4j036fl6av34zwv9-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454172
