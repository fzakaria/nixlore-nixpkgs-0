From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] various: migrate blockchains to by-name, fix gcc errors
Date: Wed, 08 Apr 2026 20:36:36 +0000
Message-ID: <508064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508064
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors several blockchain-related Nix packages to modernize their dependencies, standardize GUI handling, and improve maintainability. The main changes include updating all Qt dependencies to use the appropriate `libsForQt5` or `qt6Packages` sets, switching to explicit `withGui` options (defaulting to `true`), and introducing headless (daemon-only) variants for several packages. Additionally, some packages now use newer Boost versions, and various build and configuration improvements have been applied.

**Dependency Modernization and Standardization:**

* Updated all packages to use `libsForQt5` or `qt6Packages` for Qt dependencies and hooks, replacing direct references to `qtbase`, `qttools`, and `wrapQtAppsHook`. This ensures consistent and up-to-date Qt integration across packages.

* Replaced direct use of `autoSignDarwinBinariesHook` with `darwin.autoSignDarwinBinariesHook` for improved Darwin support.

**Headless (Daemon-only) Package Variants:**

* Added new headless variants (`*-nogui`, `*-d`) for Alfis, Bitcoin, Bitcoin Knots, Digibyte, Elements, and Groestlcoin, by overriding `withGui = false` in their respective new package files.

**Boost Version Updates:**

* Updated Digibyte to use `boost177` and Gridcoin Research to use `boost179`, ensuring compatibility and improved build stability.

**Build and Configuration Improvements:**

* Unified and improved `withGui` handling: now defaults to `true` for all packages, and all GUI-related build flags and paths are consistently set via the appropriate Qt package set.

* For Digibyte, added missing includes and Boost placeholders patch, injected C++17 compatibility flags, and disabled tests, GUI tests, and benchmarks by default for better build reliability.

**CMake/Configure Flag Corrections:**

* Fixed Groestlcoin’s CMake flags to properly handle wallet and GUI build options, and added `WITH_QRENCODE` to prevent headless QR encode crashes.

These changes collectively make the packages more maintainable, modern, and flexible, especially regarding GUI and headless builds.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508064
base-commit: 16a8293fcac50d3ce39049f70a94ef5721e052a5
