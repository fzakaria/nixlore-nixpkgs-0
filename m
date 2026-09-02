From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ghc/ng: build GHC as a set of ordinary Haskell packages
Date: Wed, 02 Sep 2026 15:50:22 +0000
Message-ID: <559193.patch.2323c83fa40e@nixpkgs.nixlore.dev>
In-Reply-To: <559193@nixpkgs.nixlore.dev>
References: <559193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559193/commits/2323c83fa40e8732c992ca764fedb8b1ba2f12fb
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs builds GHC as one `stdenv.mkDerivation` that shells out to hadrian.
Three things follow from that, and this is an alternative that does not have
them:

  o the compiler and its boot libraries are a single derivation, so a change
    to `base` rebuilds the compiler and a change to the compiler rebuilds
    `base`;
  o cross is refused outright -- `common-hadrian.nix` asserts "GHC >= 9.6
    can't be cross-compiled";
  o `lib/settings` comes from autoconf's probing and is then rewritten in
    `postInstall` by `ghc-settings-edit`, so the compiler derivation is
    coupled to the C toolchain.

Instead every GHC sub-package -- `rts`, `ghc-internal`, `base`, the `ghc`
library, `ghc-bin`, `ghc-pkg`, the build-time utilities -- is an ordinary
Haskell package built by `generic-builder` from a vendored cabal2nix
expression, and the compiler is a small derivation that gathers them into a
tree. `stable-haskell/ghc`'s Makefile is the specification for which packages
exist and in what order; none of its cabal-install patches are needed here,
because the nixpkgs package-set fixpoint already is the solver.

The bootstrap is three rungs, each an ordinary Haskell package set, and each
built the way every other compiler's set is -- a direct call to
`haskell-modules` with a `compilerConfig`, which for these is
`configuration-ghc-ng.nix`:

    haskell.packages."ghcNG-9_14-tools"    build-platform programs from the
                                           GHC tree, built by the bootstrap
                                           compiler
    haskell.packages."ghcNG-9_14-stage1"   the compiler packages with
                                           `+bootstrap`, against the old
                                           `base`. It exists because
                                           `rts/Apply.cmm` uses
                                           `PUSH_BH_UPD_FRAME`, a built-in of
                                           9.14's Cmm parser that a 9.10
                                           bootstrap lacks
    haskell.packages."ghcNG-9_14"          the boot libraries proper, built by
                                           the assembled stage1
    haskell.compiler."ghcNG-9_14"          that assembled compiler

and the same for `head`. The rungs refer to each other through `pkgs.haskell`
rather than a `let`-bound chain, which is what keeps the compiler late-bound
and gives the build/host indexing for cross for free.

Three things about that indexing are worth stating, because each was a bug
first. `-tools` and `-stage1` are build-hosted by definition -- they are the
programs that *build* a compiler -- but splicing demands a host-indexed
instance of every attribute in `haskell.packages`, and merely naming
`buildPackages.haskell.compiler."ghcNG-X-stage1"` forces one; on a cross build
that instance would want a bootstrap GHC running on the host, which hadrian
refuses, so the host instance simply is the build one. The unsuffixed rung
stays host-indexed, because the shipped compiler runs on the host, and naming
its `ghc` and `buildHaskellPackages` outright is what keeps a target-prefixed
bootstrap out of the build-hosted rungs. And `native-bignum` sweeps
`haskell.compiler` for anything starting `ghc`, so these are excluded: they
are assembled by `ghc/ng/compiler.nix`, which takes no `enableNativeBignum`.

Toolchain configuration is a `ghc-toolchain` probe of `stdenv`, written to
`lib/targets/default.target`. Because it is probed rather than guessed, a
cross target needs no new logic -- the same derivation runs against a
different `stdenv.cc`. What is left of `lib/settings.json` is build state the
probe cannot know: which RTS ways were built, the unit-id `base` ended up
with, where the package database sits. That half is Nix-authored and merged in
at assembly time, reading `base unit-id` out of the registered package.conf
rather than guessing at evaluation time, so there is no IFD.

The GHC-side changes this depends on are fetched from the branches they were
submitted on rather than vendored: the settings file becoming JSON with typed
values, Rodrigo Mesquita's move of the toolchain facts into `Target`, and two
small upstream omissions (`ghc-toolchain` declaring no license, `rts.cabal`
leaving the package root out of `include-dirs`). Two patches remain vendored,
both nixpkgs-local: `ghc-boot`'s `Setup.hs` reading its settings as JSON, and
the AArch64 clobber spelling.

Legacy Haskell sets are byte-identical throughout: `haskellPackages.aeson`,
`pandoc` and `haskell.packages.ghc984.lens` instantiate to what they did
before this branch.

Claude-Session: https://claude.ai/code/session_01BwQR9EYka93ezNSwykVXN3
---
 .../haskell/regenerate-ghc-ng-packages.sh     | 245 +++++++
 .../Cabal-syntax/generated-package.nix        |  48 ++
 .../9.14/packages/Cabal/generated-package.nix |  53 ++
 .../9.14/packages/array/generated-package.nix |  17 +
 .../9.14/packages/base/generated-package.nix  |  18 +
 .../packages/binary/generated-package.nix     |  74 ++
 .../packages/bytestring/generated-package.nix |  49 ++
 .../packages/containers/generated-package.nix |  26 +
 .../packages/deepseq/generated-package.nix    |  25 +
 .../deriveConstants/generated-package.nix     |  27 +
 .../packages/directory/generated-package.nix  |  33 +
 .../packages/exceptions/generated-package.nix |  43 ++
 .../packages/file-io/generated-package.nix    |  39 ++
 .../packages/filepath/generated-package.nix   |  54 ++
 .../packages/genapply/generated-package.nix   |  21 +
 .../genprimopcode/generated-package.nix       |  27 +
 .../packages/ghc-bignum/generated-package.nix |  19 +
 .../ghc-bin/generated-package-interpreter.nix |  53 ++
 .../packages/ghc-bin/generated-package.nix    |  40 ++
 .../ghc-boot-th-next/generated-package.nix    |  19 +
 .../ghc-boot-th/generated-package.nix         |  20 +
 .../ghc-boot/generated-package-bootstrap.nix  |  44 ++
 .../packages/ghc-boot/generated-package.nix   |  43 ++
 .../ghc-compact/generated-package.nix         |  18 +
 .../ghc-experimental/generated-package.nix    |  19 +
 .../packages/ghc-heap/generated-package.nix   |  22 +
 .../ghc-internal/generated-package.nix        |  17 +
 .../packages/ghc-pkg/generated-package.nix    |  41 ++
 .../ghc-platform/generated-package.nix        |  14 +
 .../packages/ghc-prim/generated-package.nix   |  15 +
 .../ghc-toolchain-bin/generated-package.nix   |  31 +
 .../ghc-toolchain/generated-package.nix       |  28 +
 .../ghc/generated-package-bootstrap.nix       |  81 +++
 .../ghc/generated-package-interpreter.nix     |  83 +++
 .../9.14/packages/ghc/generated-package.nix   |  82 +++
 .../ghci/generated-package-bootstrap.nix      |  45 ++
 .../ghci/generated-package-interpreter.nix    |  45 ++
 .../9.14/packages/ghci/generated-package.nix  |  44 ++
 .../haddock-api/generated-package.nix         |  74 ++
 .../haddock-library/generated-package.nix     |  47 ++
 .../packages/haddock/generated-package.nix    |  29 +
 .../packages/haskeline/generated-package.nix  |  59 ++
 .../9.14/packages/hp2ps/generated-package.nix |  12 +
 .../packages/hpc-bin/generated-package.nix    |  51 ++
 .../9.14/packages/hpc/generated-package.nix   |  29 +
 .../packages/hsc2hs/generated-package.nix     |  37 +
 .../integer-gmp/generated-package.nix         |  21 +
 .../9.14/packages/iserv/generated-package.nix |  33 +
 .../9.14/packages/mtl/generated-package.nix   |  22 +
 .../packages/os-string/generated-package.nix  |  46 ++
 .../packages/parsec/generated-package.nix     |  36 +
 .../packages/pretty/generated-package.nix     |  36 +
 .../packages/process/generated-package.nix    |  27 +
 .../remote-iserv/generated-package.nix        |  21 +
 .../packages/rts/aarch64-asm-clobbers.patch   |  13 +
 .../9.14/packages/rts/generated-package.nix   |  15 +
 .../packages/runghc/generated-package.nix     |  27 +
 .../semaphore-compat/generated-package.nix    |  24 +
 .../9.14/packages/stm/generated-package.nix   |  22 +
 .../generated-package.nix                     |  21 +
 .../generated-package.nix                     |  21 +
 .../template-haskell/generated-package.nix    |  20 +
 .../packages/terminfo/generated-package.nix   |  20 +
 .../9.14/packages/text/generated-package.nix  |  72 ++
 .../9.14/packages/time/generated-package.nix  |  45 ++
 .../transformers/generated-package.nix        |  17 +
 .../9.14/packages/unix/generated-package.nix  |  37 +
 .../9.14/packages/unlit/generated-package.nix |  12 +
 .../9.14/packages/xhtml/generated-package.nix |  18 +
 pkgs/development/compilers/ghc/ng/README.md   | 149 ++++
 .../compilers/ghc/ng/common/assemble.nix      | 201 ++++++
 .../compilers/ghc/ng/common/common-let.nix    |  37 +
 .../compilers/ghc/ng/common/default.nix       |  72 ++
 .../compilers/ghc/ng/common/overlay.nix       | 649 ++++++++++++++++++
 .../ng/common/packages/ghc-boot/overrides.nix |  51 ++
 .../packages/ghc-internal/overrides.nix       |  83 +++
 .../ghc/ng/common/packages/rts/overrides.nix  | 251 +++++++
 .../compilers/ghc/ng/common/src.nix           | 365 ++++++++++
 .../ghc/ng/common/system-cxx-std-lib.nix      |  77 +++
 .../compilers/ghc/ng/common/target.nix        | 166 +++++
 .../compilers/ghc/ng/common/testsuite.nix     | 122 ++++
 .../development/compilers/ghc/ng/compiler.nix | 197 ++++++
 pkgs/development/compilers/ghc/ng/default.nix | 190 +++++
 .../Cabal-syntax/generated-package.nix        |  48 ++
 .../head/packages/Cabal/generated-package.nix |  53 ++
 .../head/packages/array/generated-package.nix |  17 +
 .../head/packages/base/generated-package.nix  |  18 +
 .../packages/binary/generated-package.nix     |  74 ++
 .../packages/bytestring/generated-package.nix |  49 ++
 .../packages/containers/generated-package.nix |  26 +
 .../packages/deepseq/generated-package.nix    |  25 +
 .../deriveConstants/generated-package.nix     |  27 +
 .../packages/directory/generated-package.nix  |  33 +
 .../packages/exceptions/generated-package.nix |  43 ++
 .../packages/file-io/generated-package.nix    |  39 ++
 .../packages/filepath/generated-package.nix   |  54 ++
 .../packages/genapply/generated-package.nix   |  21 +
 .../genprimopcode/generated-package.nix       |  27 +
 .../packages/ghc-bignum/generated-package.nix |  19 +
 .../ghc-bin/generated-package-interpreter.nix |  56 ++
 .../packages/ghc-bin/generated-package.nix    |  40 ++
 .../ghc-boot-th-next/generated-package.nix    |  19 +
 .../ghc-boot-th/generated-package.nix         |  20 +
 .../ghc-boot/generated-package-bootstrap.nix  |  48 ++
 .../packages/ghc-boot/generated-package.nix   |  47 ++
 .../ghc-compact/generated-package.nix         |  18 +
 .../ghc-experimental/generated-package.nix    |  19 +
 .../packages/ghc-heap/generated-package.nix   |  22 +
 .../ghc-internal/generated-package.nix        |  17 +
 .../packages/ghc-pkg/generated-package.nix    |  43 ++
 .../ghc-platform/generated-package.nix        |  14 +
 .../packages/ghc-prim/generated-package.nix   |  15 +
 .../ghc-toolchain-bin/generated-package.nix   |  31 +
 .../ghc-toolchain/generated-package.nix       |  28 +
 .../ghc/generated-package-bootstrap.nix       |  83 +++
 .../ghc/generated-package-interpreter.nix     |  85 +++
 .../head/packages/ghc/generated-package.nix   |  84 +++
 .../ghci/generated-package-bootstrap.nix      |  45 ++
 .../ghci/generated-package-interpreter.nix    |  45 ++
 .../head/packages/ghci/generated-package.nix  |  44 ++
 .../haddock-api/generated-package.nix         |  78 +++
 .../haddock-library/generated-package.nix     |  47 ++
 .../packages/haddock/generated-package.nix    |  29 +
 .../packages/haskeline/generated-package.nix  |  59 ++
 .../head/packages/hp2ps/generated-package.nix |  12 +
 .../packages/hpc-bin/generated-package.nix    |  51 ++
 .../head/packages/hpc/generated-package.nix   |  29 +
 .../packages/hsc2hs/generated-package.nix     |  37 +
 .../integer-gmp/generated-package.nix         |  21 +
 .../head/packages/mtl/generated-package.nix   |  22 +
 .../packages/os-string/generated-package.nix  |  46 ++
 .../packages/parsec/generated-package.nix     |  36 +
 .../packages/pretty/generated-package.nix     |  36 +
 .../packages/process/generated-package.nix    |  27 +
 .../remote-iserv/generated-package.nix        |  21 +
 .../head/packages/rts/generated-package.nix   |  17 +
 .../packages/runghc/generated-package.nix     |  27 +
 .../semaphore-compat/generated-package.nix    |  24 +
 .../head/packages/stm/generated-package.nix   |  22 +
 .../generated-package.nix                     |  21 +
 .../generated-package.nix                     |  21 +
 .../template-haskell/generated-package.nix    |  20 +
 .../packages/terminfo/generated-package.nix   |  20 +
 .../head/packages/text/generated-package.nix  |  72 ++
 .../head/packages/time/generated-package.nix  |  45 ++
 .../transformers/generated-package.nix        |  17 +
 .../head/packages/unix/generated-package.nix  |  37 +
 .../head/packages/unlit/generated-package.nix |  12 +
 .../head/packages/xhtml/generated-package.nix |  18 +
 .../haskell-modules/configuration-ghc-ng.nix  |  88 +++
 pkgs/top-level/haskell-packages.nix           | 197 ++++++
 151 files changed, 7801 insertions(+)
 create mode 100755 maintainers/scripts/haskell/regenerate-ghc-ng-packages.sh
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/Cabal-syntax/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/Cabal/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/array/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/base/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/binary/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/bytestring/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/containers/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/deepseq/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/deriveConstants/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/directory/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/exceptions/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/file-io/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/filepath/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/genapply/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/genprimopcode/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bignum/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bin/generated-package-interpreter.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bin/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot-th-next/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot-th/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot/generated-package-bootstrap.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-compact/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-experimental/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-heap/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-internal/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-pkg/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-platform/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-prim/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-toolchain-bin/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc-toolchain/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package-bootstrap.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package-interpreter.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package-bootstrap.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package-interpreter.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/haddock-api/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/haddock-library/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/haddock/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/haskeline/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/hp2ps/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/hpc-bin/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/hpc/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/hsc2hs/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/integer-gmp/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/iserv/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/mtl/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/os-string/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/parsec/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/pretty/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/process/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/remote-iserv/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/rts/aarch64-asm-clobbers.patch
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/rts/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/runghc/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/semaphore-compat/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/stm/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell-lift/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell-quasiquoter/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/terminfo/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/text/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/time/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/transformers/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/unix/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/unlit/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/9.14/packages/xhtml/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/README.md
 create mode 100644 pkgs/development/compilers/ghc/ng/common/assemble.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/common-let.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/default.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/overlay.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/packages/ghc-boot/overrides.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/packages/ghc-internal/overrides.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/packages/rts/overrides.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/src.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/system-cxx-std-lib.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/target.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/common/testsuite.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/compiler.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/default.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/Cabal-syntax/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/Cabal/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/array/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/base/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/binary/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/bytestring/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/containers/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/deepseq/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/deriveConstants/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/directory/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/exceptions/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/file-io/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/filepath/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/genapply/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/genprimopcode/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-bignum/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-bin/generated-package-interpreter.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-bin/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-boot-th-next/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-boot-th/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-boot/generated-package-bootstrap.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-boot/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-compact/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-experimental/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-heap/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-internal/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-pkg/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-platform/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-prim/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-toolchain-bin/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc-toolchain/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package-bootstrap.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package-interpreter.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package-bootstrap.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package-interpreter.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/haddock-api/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/haddock-library/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/haddock/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/haskeline/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/hp2ps/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/hpc-bin/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/hpc/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/hsc2hs/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/integer-gmp/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/mtl/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/os-string/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/parsec/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/pretty/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/process/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/remote-iserv/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/rts/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/runghc/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/semaphore-compat/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/stm/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/template-haskell-lift/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/template-haskell-quasiquoter/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/template-haskell/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/terminfo/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/text/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/time/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/transformers/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/unix/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/unlit/generated-package.nix
 create mode 100644 pkgs/development/compilers/ghc/ng/head/packages/xhtml/generated-package.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-ghc-ng.nix

[nixlore: this patch is 302580 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/scripts/haskell/regenerate-ghc-ng-packages.sh b/maintainers/scripts/haskell/regenerate-ghc-ng-packages.sh
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/Cabal-syntax/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/Cabal-syntax/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/Cabal/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/Cabal/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/array/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/array/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/base/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/base/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/binary/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/binary/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/bytestring/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/bytestring/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/containers/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/containers/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/deepseq/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/deepseq/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/deriveConstants/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/deriveConstants/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/directory/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/directory/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/exceptions/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/exceptions/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/file-io/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/file-io/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/filepath/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/filepath/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/genapply/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/genapply/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/genprimopcode/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/genprimopcode/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bignum/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bignum/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bin/generated-package-interpreter.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bin/generated-package-interpreter.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bin/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-bin/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot-th-next/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot-th-next/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot-th/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot-th/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot/generated-package-bootstrap.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot/generated-package-bootstrap.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-boot/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-compact/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-compact/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-experimental/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-experimental/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-heap/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-heap/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-internal/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-internal/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-pkg/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-pkg/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-platform/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-platform/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-prim/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-prim/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-toolchain-bin/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-toolchain-bin/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-toolchain/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc-toolchain/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package-bootstrap.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package-bootstrap.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package-interpreter.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package-interpreter.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghc/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package-bootstrap.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package-bootstrap.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package-interpreter.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package-interpreter.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/ghci/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/haddock-api/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/haddock-api/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/haddock-library/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/haddock-library/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/haddock/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/haddock/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/haskeline/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/haskeline/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/hp2ps/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/hp2ps/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/hpc-bin/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/hpc-bin/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/hpc/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/hpc/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/hsc2hs/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/hsc2hs/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/integer-gmp/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/integer-gmp/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/iserv/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/iserv/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/mtl/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/mtl/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/os-string/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/os-string/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/parsec/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/parsec/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/pretty/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/pretty/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/process/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/process/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/remote-iserv/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/remote-iserv/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/rts/aarch64-asm-clobbers.patch b/pkgs/development/compilers/ghc/ng/9.14/packages/rts/aarch64-asm-clobbers.patch
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/rts/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/rts/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/runghc/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/runghc/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/semaphore-compat/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/semaphore-compat/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/stm/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/stm/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell-lift/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell-lift/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell-quasiquoter/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell-quasiquoter/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/template-haskell/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/terminfo/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/terminfo/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/text/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/text/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/time/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/time/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/transformers/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/transformers/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/unix/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/unix/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/unlit/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/unlit/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/9.14/packages/xhtml/generated-package.nix b/pkgs/development/compilers/ghc/ng/9.14/packages/xhtml/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/README.md b/pkgs/development/compilers/ghc/ng/README.md
diff --git a/pkgs/development/compilers/ghc/ng/common/assemble.nix b/pkgs/development/compilers/ghc/ng/common/assemble.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/common-let.nix b/pkgs/development/compilers/ghc/ng/common/common-let.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/default.nix b/pkgs/development/compilers/ghc/ng/common/default.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/overlay.nix b/pkgs/development/compilers/ghc/ng/common/overlay.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/packages/ghc-boot/overrides.nix b/pkgs/development/compilers/ghc/ng/common/packages/ghc-boot/overrides.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/packages/ghc-internal/overrides.nix b/pkgs/development/compilers/ghc/ng/common/packages/ghc-internal/overrides.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/packages/rts/overrides.nix b/pkgs/development/compilers/ghc/ng/common/packages/rts/overrides.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/src.nix b/pkgs/development/compilers/ghc/ng/common/src.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/system-cxx-std-lib.nix b/pkgs/development/compilers/ghc/ng/common/system-cxx-std-lib.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/target.nix b/pkgs/development/compilers/ghc/ng/common/target.nix
diff --git a/pkgs/development/compilers/ghc/ng/common/testsuite.nix b/pkgs/development/compilers/ghc/ng/common/testsuite.nix
diff --git a/pkgs/development/compilers/ghc/ng/compiler.nix b/pkgs/development/compilers/ghc/ng/compiler.nix
diff --git a/pkgs/development/compilers/ghc/ng/default.nix b/pkgs/development/compilers/ghc/ng/default.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/Cabal-syntax/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/Cabal-syntax/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/Cabal/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/Cabal/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/array/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/array/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/base/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/base/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/binary/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/binary/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/bytestring/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/bytestring/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/containers/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/containers/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/deepseq/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/deepseq/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/deriveConstants/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/deriveConstants/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/directory/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/directory/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/exceptions/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/exceptions/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/file-io/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/file-io/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/filepath/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/filepath/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/genapply/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/genapply/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/genprimopcode/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/genprimopcode/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-bignum/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-bignum/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-bin/generated-package-interpreter.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-bin/generated-package-interpreter.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-bin/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-bin/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot-th-next/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot-th-next/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot-th/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot-th/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot/generated-package-bootstrap.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot/generated-package-bootstrap.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-boot/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-compact/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-compact/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-experimental/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-experimental/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-heap/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-heap/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-internal/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-internal/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-pkg/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-pkg/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-platform/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-platform/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-prim/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-prim/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-toolchain-bin/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-toolchain-bin/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc-toolchain/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc-toolchain/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package-bootstrap.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package-bootstrap.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package-interpreter.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package-interpreter.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghc/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package-bootstrap.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package-bootstrap.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package-interpreter.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package-interpreter.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/ghci/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/haddock-api/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/haddock-api/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/haddock-library/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/haddock-library/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/haddock/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/haddock/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/haskeline/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/haskeline/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/hp2ps/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/hp2ps/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/hpc-bin/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/hpc-bin/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/hpc/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/hpc/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/hsc2hs/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/hsc2hs/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/integer-gmp/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/integer-gmp/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/mtl/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/mtl/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/os-string/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/os-string/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/parsec/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/parsec/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/pretty/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/pretty/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/process/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/process/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/remote-iserv/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/remote-iserv/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/rts/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/rts/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/runghc/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/runghc/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/semaphore-compat/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/semaphore-compat/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/stm/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/stm/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/template-haskell-lift/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/template-haskell-lift/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/template-haskell-quasiquoter/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/template-haskell-quasiquoter/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/template-haskell/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/template-haskell/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/terminfo/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/terminfo/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/text/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/text/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/time/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/time/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/transformers/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/transformers/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/unix/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/unix/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/unlit/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/unlit/generated-package.nix
diff --git a/pkgs/development/compilers/ghc/ng/head/packages/xhtml/generated-package.nix b/pkgs/development/compilers/ghc/ng/head/packages/xhtml/generated-package.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-ng.nix b/pkgs/development/haskell-modules/configuration-ghc-ng.nix
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2323c83fa40e8732c992ca764fedb8b1ba2f12fb.patch
