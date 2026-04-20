From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] busybox: migrate to by-name, modernize derivation
Date: Mon, 20 Apr 2026 20:02:45 +0000
Message-ID: <511853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511853
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `busybox` by moving its Nix expression to a new location and modernizing its implementation. The changes improve maintainability and fix an issue with dynamic linking when building static binaries with LLVM. The most important changes are grouped below:

**Refactoring and Modernization:**
* Moved and renamed the `busybox` package definition from `pkgs/os-specific/linux/busybox/default.nix` to `pkgs/by-name/bu/busybox/package.nix`, and updated references accordingly.
* Updated the derivation to use the new `mkDerivation` argument style with a function (`(finalAttrs: { ... })`) for better consistency and future extensibility.

**Build System Improvements:**
* Introduced a `stdenv'` variable that conditionally overrides the compiler to `clangNoLibcxx` when building with LLVM, fixing issues with `libunwind` being dynamically linked to static binaries. This logic is now internal to the package definition, removing the need for external overrides.
* Updated all references in the build process (`CONFIG_CROSS_COMPILER_PREFIX`, `CC` in `makeFlagsArray`, and `buildInputs`) to use the new `stdenv'` variable, ensuring consistent toolchain usage.

**Minor Fixes:**
* Changed fetcher attributes from `sha256` to `hash` for clarity and alignment with modern Nixpkgs conventions.
* Updated meta attribute to use `finalAttrs.version` for accuracy.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511853
base-commit: c33f0a7f62343c7bd4904c2e85640230b830bbf4
