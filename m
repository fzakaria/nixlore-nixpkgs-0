From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Sun, 14 Jun 2026 15:17:32 +0000
Message-ID: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates `mozc`, `fcitx5-mozc` and related packages. It also splits `mozc` into three packages: `mozc`, `ibus-mozc`, and `emacs-mozc`. This package has been outdated in nixpkgs for almost two years, so this update includes a number of packaging improvements and cleanups.

The updated version uses a custom Bazel builder instead of `buildBazelPackage`, since `buildBazelPackage` is not supported in Bazel 8 or later. Most of the package definitions are intentionally duplicated for readability. If a new `buildBazelPackage` like interface becomes available, it should be straightforward to switch over. The build is performed in ~~three~~ two stages:

1. Download the vendor files (bazel vendor)
2. ~~Patch the vendor files (patchelf, patchshbang)~~
3. Build the package (patch the vendor dir and bazel build)

The `jp-zip-codes` package has been removed because it was only used by mozc, and mozc now specifies a reproducible source for the zip code data.

`ibus-mozc` and `emacs-mozc` are now split into separate packages. The original definition used a flag to optionally enable ibus support, but since the ibus component can be built separately, splitting it into its own package is cleaner. Additionally, the original package always built the Emacs binary. This is now handled by the separate emacs-mozc package.

Resolves #576522

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531687
base-commit: 6fea7ad0fbe45f1d17f19cfced9dd0a843f0b148
