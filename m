From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-plugin-update: fetching Atom feeds return HTTP 404 with GitHub token
Date: Sun, 22 Feb 2026 12:54:32 +0000
Message-ID: <493019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493019
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `https://github.com/{owner}/{repo}/commits/{branch}.atom` feeds return an HTTP 404 if an `Authorization` header is passed, even for private repositories. I have not found any way to authenticate to get private feeds, it seems these are public-only URLs  (I don't particularly care about private feeds, just testing and investigating).

The problem happens automatically with `vimPluginsUpdater` when the `GITHUB_TOKEN` environment variable is set or the `--github-token` flag is passed, using either `add` or `update` sub-commands. The trigger with `GITHUB_TOKEN` is a little irritable, since I often have it exported.

https://github.com/NixOS/nixpkgs/blob/c9bcf43e95457bb8a41b4c144de5cb394afe5261/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L88-L92

https://github.com/NixOS/nixpkgs/blob/c9bcf43e95457bb8a41b4c144de5cb394afe5261/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py#L243-L244

### Steps to reproduce
```bash
export GITHUB_TOKEN=<token>
nix run  .#vimPluginsUpdater -- --debug DEBUG --no-commit update nvim-lspconfig
```
### Expected behaviour

Atom feeds are fetch without error (HTTP 200)

### Screenshots

_No response_

### Relevant log output

Output
```console
INFO:root:Chose to run command: update
DEBUG:git.util:sys.platform='linux', git_executable='/nix/store/a8mapvrhrzw6ahgb7iv72h3jbm5ghwdy-git-minimal-2.52.0/bin/git'
INFO:root:Start updating plugins
[...]
INFO:root:Fetching last commit for plugin nvim-lspconfig from https://github.com/neovim/nvim-lspconfig/@
DEBUG:root:Sending request to https://github.com/neovim/nvim-lspconfig/commits/HEAD.atom
DEBUG:root:Sending request to https://github.com/neovim/nvim-lspconfig/commits/HEAD.atom
DEBUG:root:Sending request to https://github.com/neovim/nvim-lspconfig/commits/HEAD.atom
DEBUG:root:Sending request to https://github.com/neovim/nvim-lspconfig/commits/HEAD.atom
ERROR:root:Error fetching plugin nvim-lspconfig: <HTTPError 404: 'Not Found'>
[...]
DEBUG:root:Writing into pkgs/applications/editors/vim/plugins/vim-plugin-names
HTTP Error 404: Not Found, Retrying in 3 seconds...
HTTP Error 404: Not Found, Retrying in 6 seconds...
HTTP Error 404: Not Found, Retrying in 12 seconds...
1 of 1799 were checked
updated pkgs/applications/editors/vim/plugins/generated.nix
The plugin update took 24.22s.
```
### Additional context

_No response_

### System metadata
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.20260220.c217913`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(maxime): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/59c65vmrl55gcgqaam9pxrcvqkrgvd9g-source`
```
### Notify maintainers

@teto @PerchunPak @khaneliman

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493019
