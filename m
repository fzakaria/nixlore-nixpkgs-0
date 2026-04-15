From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 17:08:31 +0000
Message-ID: <510357.r4115423381@nixpkgs.nixlore.dev>
In-Reply-To: <510357@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#pullrequestreview-4115423381
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the generated Vim plugin set in nixpkgs and adjusts the `nixpkgs-plugin-update` helper to detect Git submodules via the GitHub API.

**Changes:**
- Switch `RepoGitHub.has_submodules()` to query the GitHub REST API for `.gitmodules`.
- Update many Vim plugin pins (`rev`/`hash`) and corresponding version strings in `generated.nix`.
- Modify version prefixes for several plugins from a numeric tag to `0` (while some pins remain unchanged).

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| `pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py` | Changes GitHub submodule detection to use the REST API. |
| `pkgs/applications/editors/vim/plugins/generated.nix` | Regenerates Vim plugin pins (versions/revs/hashes), including several version-prefix regressions to `0-unstable-...`. |

Comments suppressed due to low confidence (7)
**pkgs/applications/editors/vim/plugins/generated.nix:1592**
* The `bitbake` plugin’s `version` was changed from a tagged version to `0-unstable-...` while `rev`/`hash` stay the same. If the source pin didn’t change, dropping the version prefix to `0` loses useful upstream version information and can confuse consumers relying on version comparisons. Please verify why tag detection regressed here and restore the previous version prefix if it still applies.
```
    pname = "bitbake";
    version = "0-unstable-2026-04-08";
    src = fetchFromGitHub {
      owner = "openembedded";
      repo = "bitbake";
      rev = "5d722b5d65e4eef7befe6376983385421e993f86";
      hash = "sha256-nOnNIXRUxsYNaEBhWuzCMTg37C9/S4ekxNbCpvBe+TU=";
```
**pkgs/applications/editors/vim/plugins/generated.nix:1631**
* `blink-cmp-avante`’s `version` changed from `0.1.0-unstable-...` to `0-unstable-...` without changing `rev`/`hash`. If the pinned commit is unchanged, dropping the version prefix to `0` looks like a regression in tag/version detection and reduces the usefulness of the version field. Please confirm and keep the numeric prefix when it’s known.
```
  blink-cmp-avante = buildVimPlugin {
    pname = "blink-cmp-avante";
    version = "0-unstable-2025-07-24";
    src = fetchFromGitHub {
      owner = "Kaiser-Yang";
      repo = "blink-cmp-avante";
      rev = "4f494c6e124acbe31a8f5d58effa0c14aa38a6d5";
      hash = "sha256-tozXOgP0dzIFd3a6mjGehUdytqerkWdfOo89CEVC/Rk=";
```
**pkgs/applications/editors/vim/plugins/generated.nix:2916**
* `cmp-rg`’s `version` changed from `1.3.11-unstable-...` to `0-unstable-...` with no corresponding change to `rev`/`hash`. If the pinned source didn’t change, the version prefix should generally not regress to `0`; please verify why the version/tag extraction changed here and restore the previous numeric prefix if it’s still applicable.
```
  cmp-rg = buildVimPlugin {
    pname = "cmp-rg";
    version = "0-unstable-2024-11-12";
    src = fetchFromGitHub {
      owner = "lukas-reineke";
      repo = "cmp-rg";
      rev = "70a43543f61b6083ba9c3b7deb9ccee671410ac6";
      hash = "sha256-IWYyZoXYyddW9wqR50E16IXFQAsFAjf93O/NkVGb9H8=";
```
**pkgs/applications/editors/vim/plugins/generated.nix:12410**
* `nvim-tree.lua`’s `version` changed from `1.17.0-unstable-...` to `0-unstable-...` while `rev`/`hash` are unchanged. If the pinned commit is the same, dropping the numeric version prefix is likely unintended and loses useful metadata; please confirm tag detection and restore the prior prefix if available.
```
  nvim-tree-lua = buildVimPlugin {
    pname = "nvim-tree.lua";
    version = "0-unstable-2026-04-07";
    src = fetchFromGitHub {
      owner = "nvim-tree";
      repo = "nvim-tree.lua";
      rev = "509962f21ab7289d8dcd28568af539be39a8c01e";
      hash = "sha256-EI2oVvj4YmwNf3jjLG8u0bRdj3v4L7ko1noufbf1RyA=";
    };
```
**pkgs/applications/editors/vim/plugins/generated.nix:2280**
* `claude-code-nvim`’s `version` dropped from a numeric prefix to `0-unstable-...` while the pinned `rev`/`hash` are unchanged. This reduces traceability of what upstream version is packaged and is unexpected without a source update; please double-check tag detection and restore the prior numeric prefix if available.
```
  claude-code-nvim = buildVimPlugin {
    pname = "claude-code.nvim";
    version = "0-unstable-2026-02-04";
    src = fetchFromGitHub {
      owner = "greggh";
      repo = "claude-code.nvim";
      rev = "55c0cb59828fbc3bec744288286a46f5d5750b83";
      hash = "sha256-HBHlP2k4vUCbE+Sgm6vN5XE7UGnioFvj8CI6h5H+8x8=";
```
**pkgs/applications/editors/vim/plugins/generated.nix:6016**
* `git-prompt-string-lualine-nvim`’s `version` changed from `1.0.2-unstable-...` to `0-unstable-...` while `rev`/`hash` are unchanged. This looks like a version/tag detection regression and loses useful metadata; please confirm and keep the numeric prefix when it can be derived.
```
  git-prompt-string-lualine-nvim = buildVimPlugin {
    pname = "git-prompt-string-lualine.nvim";
    version = "0-unstable-2024-04-22";
    src = fetchFromGitHub {
      owner = "mikesmithgh";
      repo = "git-prompt-string-lualine.nvim";
      rev = "5426ce15462abe4faf5cd76db7476b2686120fe9";
      hash = "sha256-BM1AEpIcOd5nr4N/ZoxK9NodiUbUuY9hw7n/wRTXzzk=";
```
**pkgs/applications/editors/vim/plugins/generated.nix:10790**
* `nginx-vim`’s `version` dropped from `1.1.0-unstable-...` to `0-unstable-...` without changing `rev`/`hash`. If the source pin didn’t change, this is a metadata regression; please double-check why the version prefix was lost and restore the prior value if still correct.
```
  nginx-vim = buildVimPlugin {
    pname = "nginx.vim";
    version = "0-unstable-2026-02-09";
    src = fetchFromGitHub {
      owner = "chr4";
      repo = "nginx.vim";
      rev = "a5991f38135d0c6c259d0b9f5e629ba33b891b9e";
      hash = "sha256-rGqNjdaK5HX6Cad3x+awRLz24PfsA+APWg+vKjWn490=";
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
