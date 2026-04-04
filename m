From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tensor: migrate to by-name, use finalAttrs
Date: Sat, 04 Apr 2026 13:45:24 +0000
Message-ID: <506627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506627
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `tensor` instant messenger application for Nixpkgs. The main focus is to modernize and relocate the package, update its dependencies to use `libsForQt5`, and improve code clarity and maintainability.

**Package relocation and refactoring:**

* Moved the `tensor` package from `pkgs/applications/networking/instant-messengers/tensor/default.nix` to `pkgs/by-name/te/tensor/package.nix`, aligning it with the by-name package structure.

**Dependency and code improvements:**

* Updated all Qt5-related dependencies (`qmake`, `wrapQtAppsHook`, `qtbase`, `qtquickcontrols`) to use the `libsForQt5` attribute set, ensuring better compatibility and future maintenance.

* Refactored the `mkDerivation` call to use the newer `finalAttrs` style and improved references to metadata within the package definition for better code clarity.

**Top-level package set cleanup:**

* Removed the old `tensor` package definition from `pkgs/top-level/all-packages.nix`, as it is now handled via the by-name package system.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506627
base-commit: 630af6a89e156e381623e2f35aaa6ac9bc89725e
