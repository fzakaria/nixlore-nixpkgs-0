From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] treewide: fix update bot failures, batch 8 (no rebuilds)
Date: Wed, 18 Nov 2026 17:48:57 +0000
Message-ID: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update bot (r-ryantm) fails on each of these 25 packages at the root, every cycle. One commit per package. Only `passthru.updateScript` changes: no version changes, and every drvPath is the same as on master, so nothing rebuilds.

- `stylelint`: `--version-regex=^([0-9.]+)$`, so the bot skips prerelease tags such as `18.0.0-next.0` (#577867).
- `python3Packages.qemu`, `i2c-tools`, `inkex`, `nftables`, `suds-community`, `phonenumberslite`, `faiss`: `updateScript = null`. Version and src come from another package (qemu, i2c-tools, inkscape, nftables, suds, phonenumbers, faiss-build), which the bot updates.
- `python3Packages.distro-info`: `gitUpdater` on the salsa.debian.org repo (`rev-prefix = "debian/"`); the src is a fetchurl, so nix-update found no tags.
- `c-ascii-render`, `bullshit`, `git-sync`, `org-freedesktop-filemanager1-common`, `raylib-games`, `revanity-go`, `sniffcrack`, `zsnow`, `mpvScripts.bdanmaku`, `mpvScripts.mpv-sub-select`: `--version=branch`. They pin a commit (`0-unstable-DATE`) and the repo has no tags, so nix-update stopped with "Please specify the version".
- `phoc`, `phosh-mobile-settings`, `stevia`, `app-icon-preview`, `palette`, `siesta`: `--url=` with the GitLab API archive URL. `fetchFromGitLab` on a self-hosted GitLab gives a plain `.git` URL, so nix-update did not know where to look.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nix-instantiate` gives the same drvPath before and after for all 25 packages.
  - [x] Ran each fixed update script: it exits 0 and picks the right version (no rc/alpha tags; for the branch ones, the `0-unstable-` prefix is kept).
  - [x] Ran `nixpkgs-review` on this PR (0 packages to build). See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590011
base-commit: 833f66b6682e526b96f5047e103feb50c0adccfa
