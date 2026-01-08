From: "fmotzet" <fmotzet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] awww: init at 0.11.2, add alias from swww (upstream rename)
Date: Thu, 08 Jan 2026 11:55:00 +0000
Message-ID: <478051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478051
X-GitHub-Login: fmotzet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed upstream renamed the project and wanted to help with the transition. Happy to make any changes if the current maintainers prefer a different approach. 
The upstream project has been renamed from `swww` to `awww` and moved from GitHub to Codeberg. https://www.lgfae.com/posts/2025-10-29-RenamingSwww.html. This implements the package transition to match upstream changes.

## Things done
- Add new `awww` package at version 0.11.2
  - Fetches from Codeberg at `codeberg.org/LGFae/awww`
  - Uses `fetchFromGitea` instead of `fetchFromGitHub`
- Add alias `swww` → `awww` with deprecation warning in `aliases.nix`
- Remove old `pkgs/by-name/sw/swww/` package directory

- Binary names remain `swww` and `swww-daemon` (upstream hasn't renamed executables yet)
- Shell completions and man pages still use `swww` naming
- Users installing `swww` will see a warning and receive `awww`
- Existing `swww` users can transition to `awww`

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478051
base-commit: dddf1ba6dbeb0fed1bed3122ca53a4aa44ba3290
