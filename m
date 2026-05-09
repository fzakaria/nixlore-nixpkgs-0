From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {rizin,cutter}: migrate to by-name
Date: Sat, 09 May 2026 14:43:34 +0000
Message-ID: <518409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518409
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the packaging for Cutter and its associated Rizin plugins to use Qt6 instead of Qt5, restructures the package locations, and introduces a new wrapper for Rizin and Cutter with plugins. The changes modernize the dependencies, improve maintainability, and streamline plugin handling.

**Migration to Qt6 and dependency updates:**

* Replaced all direct `qt5*` dependencies with their `qt6Packages` equivalents in both the Cutter and rz-ghidra package definitions, ensuring compatibility with Qt6.

* Updated `wrapQtAppsHook` to use the version from `qt6Packages` for proper application wrapping.

**Package restructuring:**

* Moved `cutter.nix` and `rz-ghidra.nix` from `pkgs/development/tools/analysis/rizin/` to the new `pkgs/by-name/cu/cutter/` and `pkgs/by-name/ri/rizin/` directories, following the by-name convention.

**Plugin and build improvements:**

* Updated the passthru for Cutter plugins to pass `qt6Packages` instead of individual Qt5 packages, simplifying plugin overrides.
* Added a new `wrapper.nix` for Rizin and Cutter, creating wrapped binaries with plugins and setting the `NIX_RZ_PREFIX` environment variable for proper plugin discovery.

**Top-level package adjustments:**

* Removed legacy references to the old Cutter and Rizin package locations from `all-packages.nix`, reflecting the migration to the by-name structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518409
base-commit: c883fe538e12239288bd5b999704ef26a6316727
