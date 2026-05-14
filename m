From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] haskellPackages: enable LiquidHaskell stack on ghc910/912/914
Date: Thu, 14 May 2026 23:01:13 +0000
Message-ID: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

I wanted to fix LiquidHaskell in nixpkgs because I'm experimenting with it together with Clash. LiquidHaskell development always targets the latest GHC, and each release supports only one GHC major version (minor versions are fine). So every package set needs the LiquidHaskell release for its GHC major version. Fixes are not backported to older releases.

This PR is now based on `haskell-updates`. There the default package set uses GHC 9.12, and Stackage Nightly already provides `liquidhaskell(-boot)` 0.9.12.2.1 and `liquid-fixpoint` 0.9.6.3.5.

- **First commit**: #595203 (`liquidhaskell-boot`: fix the parser tests for megaparsec 9.8), which every LiquidHaskell stack needs since Stackage Nightly 2026-11-25, like the already merged #595177 (`rest-rewrite`: allow QuickCheck 2.17). It drops out of this PR once #595203 is merged. The GHC 9.14 and 9.10 commits apply the same two upstream test patches to their `liquidhaskell-boot` versions.
- **`haskellPackages` (GHC 9.12)**: pin `liquid-prelude` to 0.9.12.* to match, and unbreak `liquid-{parallel,prelude,vector}`. Drop the old GHC 9.10 pins, which Stackage overrides anyway.
- **`haskell.packages.ghc914`**: the LiquidHaskell 0.9.14.1.1 stack (`liquid-fixpoint` 0.9.6.3.7, `liquid-prelude` 0.9.14.1) via the standard `extra-packages` aliases, with no IFD. The Nix-specific overrides of `liquid-fixpoint`, `liquidhaskell` and the `liquid-*` packages also apply to these aliases.
- **`haskell.packages.ghc910`**: the LiquidHaskell 0.9.10.1.2 stack (`liquid-fixpoint` 0.9.6.3.2, `liquid-prelude` 0.9.10.1.2) the same way. `liquid-fixpoint` 0.9.6.3.2 runs without its test suite, like the default `liquid-fixpoint` (ucsd-progsys/liquid-fixpoint#760: two cvc5 tests crash with `STORE_ALL`). `liquid-prelude` and `liquid-parallel` are built with `doHaddockInterfaces = false`: LiquidHaskell 0.9.10 turns itself off when a library is compiled with `-haddock`, so they would otherwise be built without their specs. `liquid-vector` is marked broken there: 0.13.1.0.2 needs `liquidhaskell >= 0.9.12.2.1`, and LiquidHaskell 0.9.10 can't parse its specs.
- **`liquid-platform`**: marked broken. Upstream retired it (ucsd-progsys/liquidhaskell#2266, removed on 2024-02-03): it only provided a `liquidhaskell` wrapper around `ghc -fplugin=LiquidHaskell`. Its last release (2024-01-29) also requires `containers < 0.7`, which excludes every GHC since 9.10, and `doJailbreak` can't relax that bound because it sits in a conditional block.
- **`liquid-fixpoint`**: wrap the installed `bin/fixpoint` with z3 and cvc5 in `PATH`, like cryptol.

### Changes since the second 2026-11-29 push

- The GHC 9.10 commit now builds `liquid-prelude` and `liquid-parallel` with `doHaddockInterfaces = false`. nixpkgs compiles libraries with `-haddock`, and LiquidHaskell 0.9.10 then turns itself off, so their specs were missing. The upstream test sample below found this. The `liquid-vector` comment is corrected accordingly.
- Rebased onto `haskell-updates` at 99f88b703a6a, which now contains #595177. `git range-diff` shows no changes, and the derivations of every LiquidHaskell package are the same as before on all three systems. The regeneration and `eval-pkg-sets.sh` checks below were redone on the new base.

### Changes in the second 2026-11-29 push

- #595177 now fetches upstream's `rest-rewrite.cabal` fix instead of jailbreaking `rest-rewrite`. The other commits are unchanged.

### Changes in the first 2026-11-29 push

- Rebased onto `haskell-updates` at 2e0e9e60c59f (Stackage Nightly 2026-11-25, Hackage snapshot 2026-11-26), on top of #595177 and #595203.
- The GHC 9.14 and 9.10 commits also apply #595203's two `liquidhaskell-boot` test patches to `liquidhaskell-boot_0_9_14_1_1` and `liquidhaskell-boot_0_9_10_1_2`. `git range-diff` shows no other changes, and the verification below was redone on the new base.

### Changes in the second 2026-11-09 push

- New last commit for the GHC 9.10 stack.

### Changes in the first 2026-11-09 push

- Rebased onto `haskell-updates` at 64f005022a62. The four commits are otherwise identical (`git range-diff` shows no changes), and the verification below was redone on the new base.

### Changes in the 2026-10-06 push

- Rebased from `master` onto `haskell-updates`. It now targets GHC 9.12 (default) and 9.14 instead of 9.10 and 9.12.
- Dropped both `store` patches: mgsloan/store#184 and mgsloan/store#185 were merged and released in store 0.7.21 and 0.7.22, and `haskell-updates` already has 0.7.22.
- Dropped the `liquid-parallel` jailbreak, because its Hackage revision 1 allows `parallel < 3.4`.

## AI disclosure

Claude Code (Claude Opus 5.5) was used in the process. Every commit has an `Assisted-by:` trailer.

## Verification

Based on `haskell-updates` at 99f88b703a6a; all results are from the derivations of ba9acda69c7c. The builds and the smoke test ran on x86_64-linux, aarch64-linux and aarch64-darwin. The `fixpoint` and `liquid-platform` checks ran on aarch64-darwin, and `eval-pkg-sets.sh` evaluated for x86_64-linux. The unmodified `maintainers/scripts/haskell/regenerate-hackage-packages.sh` makes the same change on every commit as on the base itself: there, `transitive-broken.yaml` is out of date for 54 unrelated packages since the Stackage bump (42 to add, 12 to drop). So it reproduces everything this PR generates.

- **`haskellPackages`** (GHC 9.12.4.20261102): `liquid-fixpoint` 0.9.6.3.5, `liquidhaskell(-boot)` 0.9.12.2.1, `liquid-prelude` 0.9.12.2.1, `liquid-vector` 0.13.1.0.2 and `liquid-parallel` 3.2.2.0.3 all build. The `liquidhaskell-boot` test suites pass, all 81 parser tests included.
- **`haskell.packages.ghc914`** (GHC 9.14.1): `liquid-fixpoint` 0.9.6.3.7 (both test suites pass), `liquidhaskell-boot` 0.9.14.1.1 (test suites pass, all 83 parser tests included), `liquidhaskell` 0.9.14.1.1, `liquid-prelude` 0.9.14.1, `liquid-vector` and `liquid-parallel` all build.
- **`haskell.packages.ghc910`** (GHC 9.10.3): `liquid-fixpoint` 0.9.6.3.2, `liquidhaskell(-boot)` 0.9.10.1.2, `liquid-prelude` 0.9.10.1.2 and `liquid-parallel` 3.2.2.0.3 build, and the `liquidhaskell-boot` test suites pass, all 81 parser tests included. The smoke test passes without the `liquid-vector` modules. Its standalone `fixpoint` step fails because `fixpoint` 0.9.6.3.2 can't parse the `.fq` file LiquidHaskell 0.9.10 saves (`func(0 , [@(-1); …`). So I checked the wrapper with queries from liquid-fixpoint's `tests/pos` instead; with an empty `PATH` they solve with both z3 and cvc5.
- **Smoke test on GHC 9.12 and 9.14, on all three platforms** (sources below), using `ghcWithPackages [ liquidhaskell liquid-prelude liquid-vector vector ]` with z3:
  - `ghc -fplugin=LiquidHaskell` accepts a correct module, and rejects `safeDiv 10 0` with "Liquid Type Mismatch".
  - A `ProofCombinators` proof with `--reflection --ple` checks.
  - The `liquid-vector` specs accept `v V.! 0` under `V.vlen v > 0` and reject it without that precondition.
- **Wrapped `fixpoint`**: with an empty `PATH`, it solves the query LiquidHaskell saved, with both `--solver=z3` and `--solver=cvc5`. The unwrapped binary fails with `posix_spawnp: does not exist`.
- **Upstream tests**: an evenly spread sample of 40 `tests/pos` and 40 `tests/neg` modules per stack, plus every module that imports `Data.Vector` (12 pos, 6 neg) on GHC 9.12 and 9.14, all from each release's tag and with upstream's own `unit-pos-*`/`unit-neg` module lists, flags and dependencies, behave as expected on x86_64-linux and aarch64-darwin. Like Cabal, the harness passes the dependencies with `-package-id`: `-package vector` can select `vector`'s public `benchmarks-O2` sub-library instead, which hides `Data.Vector`.
- **`liquid-platform`** fails with `containers >=0.6.4.1 && <0.7`, with and without `doJailbreak`.
- **`maintainers/scripts/haskell/eval-pkg-sets.sh`**: every package set evaluates. It skips `ghc966DebianBinary` and `microhs-boot` because their compilers don't evaluate, the same as on the base.
- **Reverse dependencies**: there are no others to build. `target` and `safe-coupling` stay transitively broken through other packages (`text-format`, and `liquid-base` → `liquid-ghc-prim`).
- **nixpkgs-review**: reports for all three systems are in the comments below.

Smoke test (`nix-build smoke.nix --arg nixpkgs ./. [--argstr compiler ghc914]`)
For `--argstr compiler ghc910`, drop `p.liquid-vector`, the `Vec.hs`/`VecBad.hs` lines and the `fixpoint` loop (see above).

`smoke.nix`:
```nix
# nix-build smoke.nix --arg nixpkgs <checkout> [--argstr compiler ghc914]
{
  nixpkgs,
  compiler ? null,
}:
let
  pkgs = import nixpkgs { };
  hp = if compiler == null then pkgs.haskellPackages else pkgs.haskell.packages.${compiler};
  ghc = hp.ghcWithPackages (p: [
    p.liquidhaskell
    p.liquid-prelude
    p.liquid-vector
    p.vector
  ]);
in
pkgs.runCommand "liquidhaskell-smoke-ghc-${hp.ghc.version}"
  {
    nativeBuildInputs = [
      ghc
      pkgs.z3
    ];
  }
  ''
    cp ${./Safe.hs} Safe.hs
    cp ${./Unsafe.hs} Unsafe.hs
    cp ${./Prelude2.hs} Prelude2.hs
    cp ${./Vec.hs} Vec.hs
    cp ${./VecBad.hs} VecBad.hs
    mkdir -p $out

    expect_ok() { ghc -c "$1" 2>&1 | tee "$out/$1.log"; test "''${PIPESTATUS[0]}" -eq 0; }
    expect_rejected() {
      if ghc -c "$1" > "$out/$1.log" 2>&1; then echo "$1 was accepted"; exit 1; fi
      cat "$out/$1.log"
      grep -q 'Liquid Type Mismatch' "$out/$1.log"
    }

    expect_ok Safe.hs
    expect_rejected Unsafe.hs
    expect_ok Prelude2.hs
    expect_ok Vec.hs
    expect_rejected VecBad.hs

    # the wrapped fixpoint must find its solvers without anything on PATH
    fq=$(find . -name 'Safe.hs.fq' | head -n 1)
    test -n "$fq"
    cp "$fq" $out/Safe.hs.fq
    for solver in z3 cvc5; do
      env -i PATH=/var/empty ${hp.liquid-fixpoint}/bin/fixpoint --solver=$solver "$fq" 2>&1 | tee "$out/fixpoint-$solver.log"
      grep -q 'Safe' "$out/fixpoint-$solver.log"
    done
    ${hp.liquid-fixpoint}/bin/fixpoint --version > $out/fixpoint-version.txt 2>&1 || true
  ''
```
`Safe.hs`:
```haskell
{-# OPTIONS_GHC -fplugin=LiquidHaskell #-}
{-@ LIQUID "--save" @-}
module Safe where

{-@ type Pos = {v:Int | v > 0} @-}

{-@ safeDiv :: Int -> Pos -> Int @-}
safeDiv :: Int -> Int -> Int
safeDiv x y = x `div` y

ok :: Int
ok = safeDiv 10 2

{-@ size :: xs:[a] -> {v:Nat | v == len xs} @-}
size :: [a] -> Int
size [] = 0
size (_:xs) = 1 + size xs
```
`Unsafe.hs`:
```haskell
{-# OPTIONS_GHC -fplugin=LiquidHaskell #-}
module Unsafe where

{-@ safeDiv :: Int -> {v:Int | v > 0} -> Int @-}
safeDiv :: Int -> Int -> Int
safeDiv x y = x `div` y

bad :: Int
bad = safeDiv 10 0
```
`Prelude2.hs`:
```haskell
{-# OPTIONS_GHC -fplugin=LiquidHaskell #-}
{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}
module Prelude2 where

import Language.Haskell.Liquid.ProofCombinators

{-@ reflect double @-}
double :: Int -> Int
double x = x + x

{-@ doubleTwo :: { double 2 == 4 } @-}
doubleTwo :: Proof
doubleTwo = trivial
```
`Vec.hs`:
```haskell
{-# OPTIONS_GHC -fplugin=LiquidHaskell #-}
module Vec where

import qualified Data.Vector as V

{-@ firstOf :: {v:V.Vector Int | V.vlen v > 0} -> Int @-}
firstOf :: V.Vector Int -> Int
firstOf v = v V.! 0
```
`VecBad.hs`:
```haskell
{-# OPTIONS_GHC -fplugin=LiquidHaskell #-}
module VecBad where

import qualified Data.Vector as V

firstOf :: V.Vector Int -> Int
firstOf v = v V.! 0
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`: a `ghc -fplugin=LiquidHaskell` smoke test on each GHC stack, plus `fixpoint` with both solvers.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/520243
base-commit: 99f88b703a6abdfbdecb57593ccdabab36ccdf0d
