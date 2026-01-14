From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] q4wine: migrate to by-name, modernize
Date: Wed, 14 Jan 2026 00:32:13 +0000
Message-ID: <479881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479881
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `q4wine` by moving its package definition to a new standardized location and updating its dependencies to use the `kdePackages` set. This helps to align the package with current best practices for KDE/Qt applications in Nixpkgs and improves maintainability.

**Refactoring and migration:**
* Renamed and moved the package definition from `pkgs/applications/misc/q4wine/default.nix` to `pkgs/by-name/q4/q4wine/package.nix`, adopting the new naming convention for easier discoverability and consistency.

**Dependency updates:**
* Updated Qt-related dependencies to use `kdePackages` (e.g., `kdePackages.qtbase` instead of `qtbase`), ensuring the package uses the latest and properly wrapped KDE/Qt libraries.

**API modernization:**
* Refactored `stdenv.mkDerivation` usage to the newer lambda-style argument passing (`stdenv.mkDerivation (finalAttrs: { ... })`) for better future compatibility and code clarity.

**Package registration cleanup:**
* Removed the old `q4wine` registration from `pkgs/top-level/all-packages.nix` to avoid duplicate or outdated references, as the new location and dependency handling make this unnecessary.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479881
base-commit: 77e3d7bd1916af720975d2a4fc70a6985c019113
