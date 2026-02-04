From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-extensions-cli: migrate to by-name
Date: Wed, 04 Feb 2026 14:50:48 +0000
Message-ID: <486941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486941
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and improves the packaging of the `gnome-extensions-cli` Python application. The package has been moved to a new location and updated to use the standard `python3Packages` set for its dependencies, which improves maintainability and consistency with other Python packages.

**Package reorganization and dependency management:**

* Moved the `gnome-extensions-cli` package from `pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix` to `pkgs/by-name/gn/gnome-extensions-cli/package.nix` for better organization.
* Updated the package to use dependencies from `python3Packages` (such as `colorama`, `packaging`, `pydantic`, etc.) instead of referencing them directly, and switched to `python3Packages.buildPythonApplication` for building.

* Updated `nativeBuildInputs` to use `python3Packages.poetry-core` instead of a direct reference.

**Top-level package list cleanup:**

* Removed the old reference to `gnome-extensions-cli` in `pkgs/top-level/all-packages.nix` to avoid duplication and ensure the new location is used.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/486941
base-commit: dff624a8c888d98be1a7648651f0fa8e0cc43acf
