From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] fcitx5{,-table-{other,extra},-rime,-hangul,-gtk,-m17n,-lua,-chewing,-anthy,-skk,-bamboo}: migrate to by-name
Date: Sun, 19 Apr 2026 14:21:31 +0000
Message-ID: <511403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511403
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the packaging of certain `fcitx5` input method modules in the Nixpkgs repository. The main focus is on moving the `fcitx5-lua` and `fcitx5-skk` packages to a new directory structure, updating their dependencies to use more modern or consistent versions, and cleaning up their references in the package list.

**Package reorganization and dependency updates:**

* Moved `fcitx5-lua` and `fcitx5-skk` package definitions from `pkgs/tools/inputmethods/fcitx5/` to `pkgs/by-name/fc/`, reflecting the new directory structure for package organization.

* Updated the `fcitx5-lua` package to use `lua5_3` explicitly as its Lua dependency, ensuring compatibility and consistency.
* Updated the `fcitx5-skk` package to use `qt6Packages` (including `fcitx5-qt` and `qtbase` from Qt6) instead of the older Qt5 versions, modernizing its Qt dependencies.

**Cleanup in package list:**

* Removed the old references to `fcitx5-lua`, `fcitx5-skk`, and other related `fcitx5` packages from `pkgs/top-level/all-packages.nix`, as part of the migration to the new package organization.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511403
base-commit: e0f4b84bc995c7010973e26bf0d3f9b6502949d8
