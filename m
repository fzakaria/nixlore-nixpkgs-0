From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] haskellPackages: bunch of Clash related fixes
Date: Sun, 06 Dec 2026 17:00:09 +0000
Message-ID: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split into smaller PRs, with the upstream PRs they use:

- #598303 haskellPackages.checked-literals: add preCheck override to fix test suite (merged), which replaced my #598376 (closed as a duplicate)
- #598433 haskellPackages: unbreak string-random, fakedata, hedgehog-fakedata and clash-lib-hedgehog
  - hiratara/hs-string-random#29 Use pcre2 instead of pcre-heavy in the tests
  - hiratara/hs-string-random#30 Allow QuickCheck 2.16 and 2.17 in quickcheck-string-random
- #598411 haskellPackages.ghc-typelits-extra: enable tests
- #598403 haskellPackages.ghc-typelits-natnormalise: patch for compile-time infinite loop
- #598520 haskellPackages.clashilator: unbreak with upstream Cabal 3.14 patches
- #598531 haskellPackages.retroclash-{lib,sim}: unbreak
- #598541 haskellPackages.clash-prelude: enable tests (merged)
- #598547 haskellPackages.{circuit-notation,clash-protocols}: unbreak
  - clash-lang/clash-protocols#208 Allow hedgehog 1.6 and 1.7
- #598783 haskellPackages.{ice40-prim,lion}: unbreak
  - standardsemiconductor/ice40-prim#16 Allow base 4.21 (GHC 9.12)
  - standardsemiconductor/lion#26 Allow base 4.21 and clash-prelude 1.10
- #598789 haskellPackages.clash-finite: unbreak (on top of #598403)
  - kleinreact/clash-finite#1 Allow clash-prelude 1.10, GHC 9.12 and the current typelits plugins
- #598804 haskellPackages.risc-v: unbreak
  - strake/risc-v.hs#1 Allow clash-prelude 1.10

Related, not part of this PR: #598796 haskellPackages.finite-typelits: patch for QuickCheck 2.17, which fixes the most common of the pre-existing failures in this PR's nixpkgs-review reports.

With #598303, checked-literals builds again, and with it the core Clash packages clash-prelude, clash-lib and clash-ghc. This fixes as much of the surrounding Clash ecosystem as builds today.

All commits are the same as in #598433, #598411, #598403, #598520, #598531, #598547, #598783, #598789 and #598804, so they drop out once those are merged:

- clash-lib-hedgehog, quickcheck-string-random, string-random (#598433): remove the obsolete `clash-lib-hedgehog < 1.9` pin, and apply hiratara/hs-string-random#29 and #30, so string-random's tests use pcre2 instead of the dropped pcre and quickcheck-string-random builds with QuickCheck 2.17. This unbreaks string-random, fakedata, hedgehog-fakedata, quickcheck-string-random and clash-lib-hedgehog.
- ghc-typelits-extra (#598411): enable tests with the same `NIX_GHC_PACKAGE_PATH_FOR_TEST` override as ghc-typelits-natnormalise and checked-literals.
- ghc-typelits-natnormalise (#598403): apply upstream's fix for a compile-time infinite loop (clash-lang/ghc-typelits-natnormalise#131) to Stackage's 0.9.6.
- clashilator (#598520): unbreak with upstream's unreleased Cabal 3.14 support (gergoerdi/clashilator#3) as patches, and the matching changes to the generated clashilator.cabal by a substitution instead of a jailbreak.
- retroclash-lib, retroclash-sim (#598531): unbreak retroclash-lib, which builds again, and with it retroclash-sim, which also gets SDL2 on darwin. There sdl2's pkg-config flags add `-lSDL2main`, which the linker doesn't find otherwise.
- ~~clash-prelude (#598541): enable tests with the same override, which its checked-literals unit tests need.~~
- circuit-notation, clash-protocols (#598547): unbreak circuit-notation, which builds again, and with it clash-protocols-base, clash-protocols and clash-vexriscv. clash-protocols gets clash-lang/clash-protocols#208 for hedgehog 1.7 instead of a jailbreak.
- ice40-prim, lion (#598783): unbreak ice40-prim, and with it lion, with upstream's unreleased bounds update, standardsemiconductor/ice40-prim#16 and standardsemiconductor/lion#26 as patches instead of jailbreaks.
- clash-finite (#598789, on top of #598403): unbreak with kleinreact/clash-finite#1 as a patch instead of a jailbreak. It needs the natnormalise fix to compile.
- risc-v (#598804): unbreak with strake/risc-v.hs#1 as a patch instead of a jailbreak.

Still broken: clash-multisignal and clash-prelude-quickcheck (written for the pre-1.0 `CLaSH` API), lambdaya-bus (Lambdaya doesn't build with current network), and the obsolete clash-{systemverilog,verilog,vhdl} 0.7.2.

The failures in the nixpkgs-review reports already happen on haskell-updates. Packages that depend on ghc-typelits-natnormalise get rebuilt here, but they're blocked by dependencies whose derivations this PR doesn't change: finite-typelits (its test suite defines an `Arbitrary Natural` instance that QuickCheck 2.17 now provides; fixed separately in #598796), ptr, pqi-ffi, ring-buffer, bytestring-strict-builder, bytestring-tree-builder, radix-tree and lrucaching; on darwin also libtorch-ffi, and ox-arrays, which includes the C11 `<threads.h>` that the macOS SDK doesn't have.

The regenerated transitive-broken.yaml and hackage-packages.nix contain only the entries these commits cause, not the unrelated drift since the last mark-broken run.

AI disclosure: Claude Code (Claude Opus 5.5) was used in the process.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598371
base-commit: ace70a818664f6a4b0d96e9ab786063cdd1fb087
