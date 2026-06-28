From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rerefined: allow QuickCheck 2.16
Date: Sun, 28 Jun 2026 22:26:31 +0000
Message-ID: <536459.c4827589392@nixpkgs.nixlore.dev>
In-Reply-To: <536459@nixpkgs.nixlore.dev>
References: <536459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536459#issuecomment-4827589392
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536459`
Commit: `8833922b3e381438c8946887b2358a3ff1d2b0db`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- haskellPackages.binrep
- haskellPackages.binrep-instances
- haskellPackages.strongweak

  :white_check_mark: 1 package built:

- haskellPackages.rerefined

---

haskellPackages.strongweak
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.5e2LZSW1yQ/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.5e2LZSW1yQ/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/zya99xkpl27h5gf3f2q3qhxv9jxk3c15-strongweak-0.12.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/9qz5s10xika9amvir3h9jm4cfn0rjiqz-strongweak-0.12.0-doc/share/doc/strongweak-0.12.0 --with-gcc=gcc --package-db=/build/tmp.5e2LZSW1yQ/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/mxq1r9w2w2y9lsqb5fkcyb5xbbki1n57-ncurses-6.6/lib --extra-lib-dirs=/nix/store/chc8cxmnqxgnf4i0y89m292wm6290qsy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib --extra-lib-dirs=/nix/store/0zc8py7pvw9wbfyym6204ddam722w7rj-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/g87r0ymgwasv3m4m4n6yplaclnll9zfn-numactl-2.0.18/lib
Using Parsec parser
Configuring strongweak-0.12.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14.2 &amp;&amp; &lt;2.16
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8b20:Distribution.Simple.Configure
</pre>

---

@raehik looks like there is more to do to fix your packages. Will you have a look?
