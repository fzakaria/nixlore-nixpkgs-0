From: "Gandharikos" <Gandharikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.project-nvim: switched from ahmedkhalf/project.nvim to DrKJeff16/project.nvim due to same-name collision
Date: Fri, 17 Oct 2025 16:11:31 +0000
Message-ID: <452970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452970
X-GitHub-Login: Gandharikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The vimPlugins.project-nvim attribute now resolves to DrKJeff16/project.nvim, which is an unrelated project. Most configs (e.g., LazyVim extras) expect ahmedkhalf/project.nvim and its module project_nvim, so this change breaks setups.

### Steps to reproduce

Install via nixpkgs:
```
programs.neovim.plugins = [ pkgs.vimPlugins.project-nvim ];
```
Build/inspect:
```
nix build nixpkgs#vimPlugins.project-nvim -L
```
Observe the source repo is DrKJeff16/project.nvim; Neovim configs expecting:
```
require("project_nvim")
```
### Expected behaviour

vimPlugins.project-nvim should refer to ahmedkhalf/project.nvim (the widely used project).

### Screenshots

### Relevant log output
```console
to run config for project.nvim ...gins/LazyVim/lua/lazyvim/plugins/extras/util/project.lua:93: module 'project_nvim' not found: no field package.preload['project_nvim'] cache_loader: module 'project_nvim' not found cache_loader_lib: module 'project_nvim' not found no file '/nix/store/w997z7g0ii6figi4z98id0b0yn2jzala-luajit-2.1.1741730670-env/share/lua/5.1/project_nvim.lua' no file '/nix/store/w997z7g0ii6figi4z98id0b0yn2jzala-luajit-2.1.1741730670-env/share/lua/5.1/project_nvim/init.lua' no file '/nix/store/w997z7g0ii6figi4z98id0b0yn2jzala-luajit-2.1.1741730670-env/lib/lua/5.1/project_nvim.so' # stacktrace: - /nix/store/xb8ppwxhjirxcaz1aa3hgam5bd8nd3nk-lazy-plugins/LazyVim/lua/lazyvim/plugins/extras/util/project.lua:93 _in_ **config**
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

No maintainer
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
GitHub: https://github.com/NixOS/nixpkgs/issues/452970
