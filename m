From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskellPackages: various cleanups in main.yaml
Date: Sat, 05 Sep 2026 17:00:33 +0000
Message-ID: <560252.c5553369151@nixpkgs.nixlore.dev>
In-Reply-To: <560252@nixpkgs.nixlore.dev>
References: <560252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560252#issuecomment-5553369151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560252`
Commit: `c7456156719bfd97997bdf9f542c7ae27431693e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.keymapp
- smlfut

  :white_check_mark: 14 packages built:

- futhark
- haskell.package-list
- haskellPackages.archive-libarchive
- haskellPackages.chs-cabal
- haskellPackages.cpkg
- haskellPackages.futhark
- haskellPackages.futhark-manifest
- haskellPackages.grapesy
- haskellPackages.http2-tls
- haskellPackages.libarchive
- haskellPackages.mighttpd2
- haskellPackages.shake-futhark
- haskellPackages.wai-app-file-cgi
- haskellPackages.x509-ocsp

---

haskellPackages.keymapp
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Replace Cabal file with edited version from mirror://hackage/keymapp-0.1.0/revision/1.cabal.
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.uXauxcq7Wi/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.uXauxcq7Wi/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/94s4zha1qwxswbz9ryfk8047inqwrzg3-keymapp-0.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/g675cqx9avvpad10rlpwimprj67h36hs-keymapp-0.1.0-doc/share/doc/keymapp-0.1.0 --with-gcc=gcc --package-db=/build/tmp.uXauxcq7Wi/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/zz125vwahb637g5ckl046ll8fcqmc8pk-ncurses-6.6/lib --extra-lib-dirs=/nix/store/wb232z007b8qynidq89lli8lb2c4q0r4-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/3cfcygkbamw4b9snazj1xl4x5snhf62c-elfutils-0.195/lib --extra-lib-dirs=/nix/store/jwyskbj2mc7izs67ib2msydsh0vbnwl9-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/s8g1cy79c0rmzvxrj8qqslbzk31jh3a6-numactl-2.0.18/lib
Using Parsec parser
Configuring keymapp-0.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    grapesy &gt;=1.0 &amp;&amp; &lt;1.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6460:Distribution.Simple.Configure
</pre>

smlfut
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash
mlton -output smlfut src/smlfut.mlb
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
check flags: -j32 SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash VERBOSE=y run_test
futhark c --library test/test.fut
./smlfut --poly-arrays test/test.json -o test_mlton_poly
./smlfut --mono-arrays test/test.json -o test_mlton_mono
./smlfut --target=mlkit test/test.json -o test_mlkit
unhandled exception: Fail: Missing key: outputs
unhandled exception: Fail: Missing key: outputs
unhandled exception: Fail: Missing key: outputs
make: *** [Makefile:18: test_mlton_poly/test.sml] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:24: test_mlkit/test.sml] Error 1
make: *** [Makefile:21: test_mlton_mono/test.sml] Error 1</pre>
