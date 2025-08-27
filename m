From: "quantum9Innovation" <quantum9Innovation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.fourmolu_0_18_0_0
Date: Wed, 27 Aug 2025 00:55:14 +0000
Message-ID: <437350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437350
X-GitHub-Login: quantum9Innovation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix run nixpkgs#haskellPackages.fourmolu_0_18_0_0`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

I get 500 Internal Server Error when searching for this on the Hydra dashboard

### Relevant log output
```console
Running phase: setupCompilerEnvironmentPhase
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
Build with /nix/store/in754gi2ja00qvysc29vzx7xagyivqwb-ghc-9.8.4.
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bdgihab2nhn6ywibdkvq6ik9d90f6hw0-fourmolu-0.18.0.0.tar.gz
source root is fourmolu-0.18.0.0
setting SOURCE_DATE_EPOCH to timestamp 1737838769 of file "fourmolu-0.18.0.0/tests/Spec.hs"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.xpQPs1zWzy/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.xpQPs1zWzy/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/rb5m959zykshz417547cfrj2i99hbwsn-fourmolu-0.18.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/x9a9gi3nsdhzz4c4cnsaiqlldg0g50j6-fourmolu-0.18.0.0-doc/share/doc/fourmolu-0.18.0.0 --with-gcc=gcc --package-db=/build/tmp.xpQPs1zWzy/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib --extra-lib-dirs=/nix/store/v4vqyvb5gq799b1v3qf5lyyij7pnjfiz-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/n5fkds5i1pzcbv85x4v89hdlbx2l9kwz-elfutils-0.193/lib --extra-lib-dirs=/nix/store/b3fnpzhiqz05x68kmar2av1n5ma5s316-gmp-with-cxx-6.3.0/lib
Using Parsec parser
Configuring fourmolu-0.18.0.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-2169:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
Cabal-syntax >=3.14 && <3.15,
Diff >=1 && <2,
ghc-lib-parser >=9.12 && <9.13
```
### Additional context

The `fourmolu` package works fine, but it is version 15, and there is no other version 18 package available on `nixpkgs`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250725.7fd36ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/nzkmbbqv7r856kckd7v8ywz23lkmgh0w-source`

### Notify maintainers

@NixOS/haskell

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437350
