From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Thu, 04 Jun 2026 10:45:52 +0000
Message-ID: <521260.c4621411652@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4621411652
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone,

we are upgrading to GHC 9.12 and jumping to current Stackage Nightly! Below is a list of packages that have a maintainer listed and fail to build (or have a failing dependency). You can view the [full (regularly updated) report here](https://github.com/cdepillabout/nix-haskell-updates-status) as well as the [Hydra jobset](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates). As usual, many failures are due to upper bounds (QuickCheck, base, Cabal, optparse-applicative, …), so hopefully not too bad.

It would be helpful if you could tell us when/if you'll (approximately) get around to looking into the failures, so we can plan a little better. It'd be great if we could wrap this PR up in the next two weeks!

Note that any regressions that are attributable to bugs in GHC 9.12.3 (or 9.12.4) don't require any immediate action, we are hopefully going to be able to upgrade to 9.12.5 before the end of this cycle.

#### Maintained Linux packages with build failure
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330638278) [haskellPackages.bytezap](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.bytezap) @raehik
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330638363) [haskellPackages.cabal-plan-bounds](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.cabal-plan-bounds) @nomeata https://github.com/nomeata/cabal-plan-bounds/issues/28
- [ ] [changelog-d](https://hydra.nixos.org/eval/1825756?filter=changelog-d) @roberth
  - [[🐧❌]](https://hydra.nixos.org/build/330636816) [toplevel](https://hydra.nixos.org/eval/1825756?filter=changelog-d)
  - [[🐧❌]](https://hydra.nixos.org/build/330638424) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.changelog-d)
- [x] [[🐧❌]](https://hydra.nixos.org/build/330639112) [haskellPackages.duckdb-simple](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.duckdb-simple) @Ai-Ya-Ya https://github.com/NixOS/nixpkgs/pull/528095
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330639280) [haskellPackages.essence-of-live-coding-warp](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.essence-of-live-coding-warp) @turion
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330639390) [haskellPackages.eventlog2html](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.eventlog2html) @maralorn
- [x] [[🐧❌]](https://hydra.nixos.org/build/330639501) [haskellPackages.fused-effects](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.fused-effects) @mangoiv https://github.com/NixOS/nixpkgs/pull/531331
- [x] [gitit](https://hydra.nixos.org/eval/1825756?filter=gitit) @sternenseemann https://github.com/jgm/gitit/pull/713 https://github.com/NixOS/nixpkgs/pull/530271
  - [[🐧❌]](https://hydra.nixos.org/build/330636890) [toplevel](https://hydra.nixos.org/eval/1825756?filter=gitit)
  - [[🐧❌]](https://hydra.nixos.org/build/330639780) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.gitit)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330640281) [haskellPackages.hercules-ci-optparse-applicative](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hercules-ci-optparse-applicative) @roberth
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330640294) [haskellPackages.hevm](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hevm) @arcz
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330641537) [haskellPackages.mighttpd2](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.mighttpd2) @sternenseemann
- [x] [[🐧❌]](https://hydra.nixos.org/build/330644544) [mkjson](https://hydra.nixos.org/eval/1825756?filter=mkjson) @athas https://github.com/NixOS/nixpkgs/pull/527977
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330641512) [haskellPackages.monad-bayes](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.monad-bayes) @turion
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330641587) [haskellPackages.monad-schedule](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.monad-schedule) @turion
- [x] [nix-diff](https://hydra.nixos.org/eval/1825756?filter=nix-diff) @Gabriella439 @sorki @terlar https://github.com/Gabriella439/nix-diff/pull/107 https://github.com/NixOS/nixpkgs/pull/530271
  - [[🐧❌]](https://hydra.nixos.org/build/330644549) [toplevel](https://hydra.nixos.org/eval/1825756?filter=nix-diff)
  - [[🐧❌]](https://hydra.nixos.org/build/330641783) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.nix-diff)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330641930) [haskellPackages.optics](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.optics) @maralorn
- [x] [[🐧❌]](https://hydra.nixos.org/build/330641941) [haskellPackages.optparse-applicative-cmdline-util](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.optparse-applicative-cmdline-util) @slotThe #529097
- [x] [[🐧❌]](https://hydra.nixos.org/build/330642258) [haskellPackages.postgres-websockets](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.postgres-websockets) @wolfgangwalther https://github.com/diogob/postgres-websockets/issues/113 https://github.com/NixOS/nixpkgs/pull/530271
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330642694) [haskellPackages.rerefined](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.rerefined) @raehik
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330643042) [haskellPackages.shh](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.shh) @maralorn
- [x] [[🐧❌]](https://hydra.nixos.org/build/330643220) [haskellPackages.sound-collage](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.sound-collage) @thielema #529097
- [ ] [taffybar](https://hydra.nixos.org/eval/1825756?filter=taffybar) @rvl
  - [[🐧❗]](https://hydra.nixos.org/build/330644649) [toplevel](https://hydra.nixos.org/eval/1825756?filter=taffybar)
  - [[🐧❌]](https://hydra.nixos.org/build/330643582) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.taffybar)
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330643556) [haskellPackages.taskwarrior](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.taskwarrior) @maralorn
- [ ] [[🐧❌]](https://hydra.nixos.org/build/330643869) [haskellPackages.turtle](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.turtle) @Gabriella439
- [ ] [weeder](https://hydra.nixos.org/eval/1825756?filter=weeder) @maralorn
  - [[🐧❌]](https://hydra.nixos.org/build/330636922) [haskell.packages.ghc9103](https://hydra.nixos.org/eval/1825756?filter=haskell.packages.ghc9103.weeder)
  - [[🐧❌]](https://hydra.nixos.org/build/330636938) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1825756?filter=haskell.packages.ghc948.weeder)
  - [[🐧❌]](https://hydra.nixos.org/build/330636959) [haskell.packages.ghc967](https://hydra.nixos.org/eval/1825756?filter=haskell.packages.ghc967.weeder)
  - [[🐧❌]](https://hydra.nixos.org/build/330637019) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1825756?filter=haskell.packages.ghc984.weeder)
  - [[🐧❌]](https://hydra.nixos.org/build/330644286) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.weeder)
#### Maintained Linux packages with failed dependency
- [x] [[🐧❗]](https://hydra.nixos.org/build/330638159) [haskellPackages.beam-duckdb](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.beam-duckdb) @Ai-Ya-Ya https://github.com/NixOS/nixpkgs/pull/528095
- [ ] [bench](https://hydra.nixos.org/eval/1825756?filter=bench) @Gabriella439
  - [[🐧❗]](https://hydra.nixos.org/build/330636814) [toplevel](https://hydra.nixos.org/eval/1825756?filter=bench)
  - [[🐧❗]](https://hydra.nixos.org/build/330638043) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.bench)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330638180) [haskellPackages.binrep](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.binrep) @raehik
- [x] [[🐧❗]](https://hydra.nixos.org/build/330638216) [haskellPackages.blockfrost-client](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.blockfrost-client) @sorki
- [x] [cabal2nix](https://hydra.nixos.org/eval/1825756?filter=cabal2nix) @sternenseemann
  - [[🐧❗]](https://hydra.nixos.org/build/330636838) [toplevel](https://hydra.nixos.org/eval/1825756?filter=cabal2nix)
- [x] [cachix](https://hydra.nixos.org/eval/1825756?filter=cachix) @domenkozar #529097
  - [[🐧❗]](https://hydra.nixos.org/build/330636908) [toplevel](https://hydra.nixos.org/eval/1825756?filter=cachix)
  - [[🐧❗]](https://hydra.nixos.org/build/330638352) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.cachix)
- [ ] [dhall-docs](https://hydra.nixos.org/eval/1825756?filter=dhall-docs) @Gabriella439
  - [[🐧❗]](https://hydra.nixos.org/build/330636839) [toplevel](https://hydra.nixos.org/eval/1825756?filter=dhall-docs)
  - [[🐧❗]](https://hydra.nixos.org/build/330638951) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.dhall-docs)
- [ ] [dhall-nixpkgs](https://hydra.nixos.org/eval/1825756?filter=dhall-nixpkgs) @Gabriella439
  - [[🐧❗]](https://hydra.nixos.org/build/330636866) [toplevel](https://hydra.nixos.org/eval/1825756?filter=dhall-nixpkgs)
  - [[🐧❗]](https://hydra.nixos.org/build/330638961) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.dhall-nixpkgs)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330636897) [echidna](https://hydra.nixos.org/eval/1825756?filter=echidna) @arcz @hellwolf
- [x] [[🐧❗]](https://hydra.nixos.org/build/330636943) [elmPackages.elm-format](https://hydra.nixos.org/eval/1825756?filter=elmPackages.elm-format) @avh4 @turboMaCk
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330639683) [haskellPackages.ghc-vis](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.ghc-vis) @dalpd
- [ ] [haskell-language-server](https://hydra.nixos.org/eval/1825756?filter=haskell-language-server) @maralorn
  - [[🐧❗]](https://hydra.nixos.org/build/330637051) [toplevel](https://hydra.nixos.org/eval/1825756?filter=haskell-language-server)
  - [[🐧❗]](https://hydra.nixos.org/build/330636979) [haskell.packages.ghc9123](https://hydra.nixos.org/eval/1825756?filter=haskell.packages.ghc9123.haskell-language-server)
  - [[🐧❗]](https://hydra.nixos.org/build/330638315) [haskell.packages.ghc967](https://hydra.nixos.org/eval/1825756?filter=haskell.packages.ghc967.haskell-language-server)
  - [[🐧❗]](https://hydra.nixos.org/build/330638289) [haskell.packages.ghc984](https://hydra.nixos.org/eval/1825756?filter=haskell.packages.ghc984.haskell-language-server)
  - [[🐧❗]](https://hydra.nixos.org/build/330640488) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.haskell-language-server)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330637059) [hci](https://hydra.nixos.org/eval/1825756?filter=hci) @roberth
- [ ] [hercules-ci-agent](https://hydra.nixos.org/eval/1825756?filter=hercules-ci-agent) @roberth
  - [[🐧❗]](https://hydra.nixos.org/build/330644546) [toplevel](https://hydra.nixos.org/eval/1825756?filter=hercules-ci-agent)
  - [[🐧❗]](https://hydra.nixos.org/build/330640311) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hercules-ci-agent)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330640274) [haskellPackages.hercules-ci-api](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hercules-ci-api) @roberth
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330640275) [haskellPackages.hercules-ci-api-agent](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hercules-ci-api-agent) @roberth
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330640276) [haskellPackages.hercules-ci-api-core](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hercules-ci-api-core) @roberth
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330640279) [haskellPackages.hercules-ci-cli](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hercules-ci-cli) @roberth
- [x] [hinit](https://hydra.nixos.org/eval/1825756?filter=hinit) @poscat0x04
  - [[🐧❗]](https://hydra.nixos.org/build/330644534) [toplevel](https://hydra.nixos.org/eval/1825756?filter=hinit)
  - [[🐧❗]](https://hydra.nixos.org/build/330640332) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hinit)
- [x] [[🐧❗]](https://hydra.nixos.org/build/330640400) [haskellPackages.hnix-store-remote_0_7_0_0](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.hnix-store-remote_0_7_0_0) @Anton-Latukha @sorki #529097
- [x] [[🐧❗]](https://hydra.nixos.org/build/330640854) [haskellPackages.ihp-ide](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.ihp-ide) @mpscholten
- [ ] [lambdabot](https://hydra.nixos.org/eval/1825756?filter=lambdabot) @ncfavier
  - [[🐧❗]](https://hydra.nixos.org/build/330644571) [toplevel](https://hydra.nixos.org/eval/1825756?filter=lambdabot)
  - [[🐧❗]](https://hydra.nixos.org/build/330641278) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.lambdabot)
- [x] [[🐧❗]](https://hydra.nixos.org/build/330641206) [haskellPackages.liquid-fixpoint](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.liquid-fixpoint) @ulysses4ever #529097
- [x] [[🐧❗]](https://hydra.nixos.org/build/330641209) [haskellPackages.liquidhaskell](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.liquidhaskell) @ulysses4ever #529097
- [x] [[🐧❗]](https://hydra.nixos.org/build/330641208) [haskellPackages.liquidhaskell-boot](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.liquidhaskell-boot) @ulysses4ever #529097
- [x] [[🐧❗]](https://hydra.nixos.org/build/330641642) [haskellPackages.mpi-hs-store](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.mpi-hs-store) @sheepforce #529097
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330644554) [nix-output-monitor](https://hydra.nixos.org/eval/1825756?filter=nix-output-monitor) @maralorn
- ~~[x] [[🐧❗]](https://hydra.nixos.org/build/330644566) [pakcs](https://hydra.nixos.org/eval/1825756?filter=pakcs) @t4ccer~~
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330642065) [haskellPackages.patat](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.patat) @dalpd
- [x] [postgrest](https://hydra.nixos.org/eval/1825756?filter=postgrest) @wolfgangwalther https://github.com/NixOS/nixpkgs/pull/524050
  - [[🐧❗]](https://hydra.nixos.org/build/330642510) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.postgrest)
  - [[🐧❗]](https://hydra.nixos.org/build/330644669) [pkgsStatic.haskell.packages.native-bignum.ghc948](https://hydra.nixos.org/eval/1825756?filter=pkgsStatic.haskell.packages.native-bignum.ghc948.postgrest)
  - [[🐧❗]](https://hydra.nixos.org/build/330644670) [pkgsStatic.haskellPackages](https://hydra.nixos.org/eval/1825756?filter=pkgsStatic.haskellPackages.postgrest)
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330642494) [haskellPackages.proto3-suite](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.proto3-suite) @alexfmpe
- [x] [[🐧❗]](https://hydra.nixos.org/build/330643721) [haskellPackages.reanimate](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.reanimate) @Ai-Ya-Ya https://github.com/zellige/hs-geojson/issues/36
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330642736) [haskellPackages.rhine](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.rhine) @turion
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330642751) [haskellPackages.rhine-gloss](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.rhine-gloss) @turion
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330643043) [haskellPackages.shh-extras](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.shh-extras) @maralorn
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330643389) [haskellPackages.strongweak](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.strongweak) @raehik
- [x] [[🐧❗]](https://hydra.nixos.org/build/330643414) [haskellPackages.svgcairo](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.svgcairo) @dalpd https://github.com/NixOS/nixpkgs/pull/531655
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330644667) [tamarin-prover](https://hydra.nixos.org/eval/1825756?filter=tamarin-prover) @thoughtpolice
- [x] [[🐧❗]](https://hydra.nixos.org/build/330643709) [haskellPackages.threadscope](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.threadscope) @maralorn https://github.com/NixOS/nixpkgs/pull/531655
- [ ] [[🐧❗]](https://hydra.nixos.org/build/330643964) [haskellPackages.unclogging](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.unclogging) @mangoiv
- [ ] [[🐧❗]](https://hydra.nixos.org/build/329126914) [tests.haskell.upstreamStackHpackVersion](https://hydra.nixos.org/eval/1825756?filter=tests.haskell.upstreamStackHpackVersion) @cdepillabout
- [x] [xmonad](https://hydra.nixos.org/eval/1825756?filter=xmonad) @dschrempf @ivanbrennan @peti @slotThe
  - [[🐧✅]](https://hydra.nixos.org/build/330644377) [haskellPackages](https://hydra.nixos.org/eval/1825756?filter=haskellPackages.xmonad)
  - [[🐧❗]](https://hydra.nixos.org/build/330644612) [nixosTests](https://hydra.nixos.org/eval/1825756?filter=nixosTests.xmonad) https://github.com/gtk2hs/gtk2hs/pull/349 https://github.com/NixOS/nixpkgs/pull/531655
