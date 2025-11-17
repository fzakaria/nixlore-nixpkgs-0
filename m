From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight,clight-gui,clightd: migrate to pkgs/by-name
Date: Mon, 17 Nov 2025 15:05:44 +0000
Message-ID: <462596.r3473188892@nixpkgs.nixlore.dev>
In-Reply-To: <462596@nixpkgs.nixlore.dev>
References: <462596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462596#pullrequestreview-3473188892
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates three related packages (clight, clight-gui, and clightd) from `pkgs/applications/misc/clight/` to the new `pkgs/by-name/cl/` structure and modernizes their derivations to follow current Nixpkgs best practices.

- Adopts the `finalAttrs` pattern for `stdenv.mkDerivation` instead of `rec`
- Updates `fetchFromGitHub` to use `tag`/`hash` for tagged releases (clight and clightd)
- Refactors meta blocks to use explicit `lib.*` prefixes instead of `with lib;`

### Reviewed Changes

Copilot reviewed 4 out of 4 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes old package call sites for clight, clight-gui, and clightd |
| pkgs/by-name/cl/clightd/package.nix | Migrates clightd package with finalAttrs pattern and modernized meta block |
| pkgs/by-name/cl/clight/package.nix | Migrates clight package with finalAttrs pattern and modernized meta block |
| pkgs/by-name/cl/clight-gui/package.nix | Migrates clight-gui package, consolidates Qt dependencies under libsForQt5, adds CMake version bump |

Comments suppressed due to low confidence (1)
**pkgs/by-name/cl/clight-gui/package.nix:29**
* [nitpick] Inconsistent usage of `libsForQt5`. The `buildInputs` uses `with libsForQt5;` while `nativeBuildInputs` explicitly prefixes `libsForQt5.wrapQtAppsHook`. For consistency with the rest of the modernization (removing `with` from meta blocks), consider using explicit prefixes:
```nix
buildInputs = [
  libsForQt5.qtbase
  libsForQt5.qtcharts
];
```
---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
