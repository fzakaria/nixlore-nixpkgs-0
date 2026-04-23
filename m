From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gerbv: migrate to by-name, modernize derivation
Date: Thu, 23 Apr 2026 01:03:12 +0000
Message-ID: <512610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512610
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the packaging of the `gerbv` application. The package definition has been moved to a new location, and the build expression has been modernized and refactored for better maintainability. The most important changes are summarized below:

**Package refactoring and migration:**

* The `gerbv` package definition was moved from `pkgs/applications/science/electronics/gerbv/default.nix` to `pkgs/by-name/ge/gerbv/package.nix`, following the new package organization.

**Build expression modernization:**

* Refactored the package to use the `stdenv.mkDerivation (finalAttrs: { ... })` style instead of the older `rec` form, and updated references from `version` to `finalAttrs.version` throughout the expression for consistency and future-proofing.

* Updated the `cairo` dependency to use `cairo.override { x11Support = true; }` directly in `buildInputs`, ensuring X11 support is enabled for the build.

**Top-level package set cleanup:**

* Removed the old `gerbv` entry from `pkgs/top-level/all-packages.nix` since the package is now handled by the new by-name infrastructure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512610
base-commit: 7839191c13c9e78edf6fc4cd704e47a4369beaa9
