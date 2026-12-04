From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.bench: jailbreak for optparse-applicative 0.19
Date: Fri, 04 Dec 2026 22:32:09 +0000
Message-ID: <597702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597702
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following `bench` build failure [reproduced on Hydra](https://hydra.nixos.org/build/354011143#11440) and has been superficially tested with the `bench 'sleep 1'` and `bench --help 'sleep 1'` commands:

> ```
> Running phase: setupCompilerEnvironmentPhase
> Build with /nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102.
> Running phase: unpackPhase
> unpacking source archive /nix/store/wai74ayb6xssz7xfm68zwmxnwz386ml6-bench-1.0.13.tar.gz
> source root is bench-1.0.13
> setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "bench-1.0.13/src/Main.hs"
> Running phase: patchPhase
> Replace Cabal file with edited version from mirror://hackage/bench-1.0.13/revision/1.cabal.
> Running phase: compileBuildDriverPhase
> setupCompileFlags: -package-db=/build/tmp.Zu01fews3J/setup-package.conf.d -threaded
> [1 of 2] Compiling Main             ( Setup.hs, /build/tmp.Zu01fews3J/Main.o )
> [2 of 2] Linking Setup
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> configureFlags: --verbose --prefix=/nix/store/567rj24llbw9bw0d3x7czk49q91sx3v7-bench-1.0.13 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.Zu01fews3J/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib
> Using Parsec parser
> Configuring bench-1.0.13...
> Error: [Cabal-8010]
> Encountered missing or private dependencies:
>     optparse-applicative >=0.14.0.0 && <0.19
> CallStack (from HasCallStack):
>   dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-bb32:Distribution.Simple.Configure
> ```
>
> -- https://hydra.nixos.org/log/1r82fwjv35hh1qj2k2z45klyi3s25wzs-bench-1.0.13.drv

Although the following upstream patch works equally well, this patch uses the seemingly more common `doJailbreak` function:
```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 448bc7325527..00ff9b8c364e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1624,6 +1624,8 @@ with haskellLib;
   # Patch from https://github.com/gtk2hs/gtk2hs/pull/349
   glib = appendPatches [ ./patches/glib-support-rts-at-least-9.12.3-and-9.14.patch ] super.glib;

+  bench = appendPatch ./patches/bench-optparse-applicative.patch super.bench;
+
   # Too strict upper bound on tasty-hedgehog (<1.5)
   # https://github.com/typeclasses/ascii-predicates/pull/1
   ascii-predicates = doJailbreak super.ascii-predicates;
diff --git a/pkgs/development/haskell-modules/patches/bench-optparse-applicative.patch b/pkgs/development/haskell-modules/patches/bench-optparse-applicative.patch
new file mode 100644
index 000000000000..257a8871264e
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/bench-optparse-applicative.patch
@@ -0,0 +1,13 @@
+diff --git a/bench.cabal b/bench.cabal
+index 978c632..13714a1 100644
+--- a/bench.cabal
++++ b/bench.cabal
+@@ -26,7 +26,7 @@ executable bench
+   default-language:    Haskell2010
+   build-depends:       base                 >= 4.5      && < 5
+                      , criterion            >= 1.4      && < 1.7
+-                     , optparse-applicative >= 0.14.0.0 && < 0.19
++                     , optparse-applicative >= 0.14.0.0 && < 0.20
+                      , process              >= 1.3      && < 1.7
+                      , silently             >= 1.1.1    && < 1.3
+                      , text                                < 2.2
```
CC: @Gabriella439

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597702
base-commit: d2b1733fb023e0c1817705c61f23903fb4e77cce
