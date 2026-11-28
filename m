From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/security-wrappers: extract unsecvars.h without glibc build inputs
Date: Sat, 28 Nov 2026 14:54:34 +0000
Message-ID: <594594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594594
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/modules/security/wrappers/default.nix` currently extracts `sysdeps/generic/unsecvars.h` via `lib.overrideDerivation (pkgs.srcOnly pkgs.glibc) ...`.

Originally introduced in #259039 as a quick way to unpack and patch `glibc` without copying the full source tree into `$out`, this pattern became a cross-musl blocker after subsequent `srcOnly` changes (#345198 using the derivation's own `stdenv`, and #425937 switching to `attrs.overrideAttrs` for `__structuredAttrs = true` derivations like `glibc`). Because `overrideAttrs` preserves `pkgs.glibc`'s target `stdenv` (`gccCrossLibcStdenv`), `depsBuildBuild`, `nativeBuildInputs` (`bison`, `gettext`, `python3Minimal`), `buildInputs` (`linuxHeaders`), `configureFlags`, and `makeFlags` (`user-defined-trusted-dirs=${libgcc}/lib`, pulling in `glibc-nolibgcc`), cross-building a musl nixos system attempts to build target `glibc` / `glibc-nolibgcc` just to copy one header.

So we can extract `sysdeps/generic/unsecvars.h` directly using `pkgs.buildPackages.stdenvNoCC.mkDerivation` with `inherit (pkgs.glibc) src patches;` instead. This drops all target toolchain build inputs from `unsecvars`. Note that custom `postPatch` hooks on `pkgs.glibc` are no longer inherited by `unsecvars`, though `pkgs/development/libraries/glibc/common.nix` does not patch `sysdeps/generic/unsecvars.h`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594594
base-commit: 4a180f75fc5c0452b4d62bc95e64f1f7ce8c3503
