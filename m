From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 12:23:39 +0000
Message-ID: <440410.c3262050560@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3262050560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd say we update `ghc963Binary` to `ghc967Binary` and then use 9.6.7 consistently.
> 
> I pushed a commit to do that, but am still building on various systems now.

Unfortunately, this fails for GHC 9.8.4 on both linux archs. It works for GHC 9.8.4 on aarch64-darwin and for GHC 9.10.2 on aarch64-darwin, aarch64-linux and x86_64-linux.

The errors I am getting on Linux are like this:

```
| Configure package 'ghc-bin'
| Copy file: mk/system-cxx-std-lib-1.0.conf => _build/stage0/inplace/package.conf.d/system-cxx-std-lib-1.0.conf
| Run GhcPkg Update (Stage0 InTreeLibs): _build/stage0/compiler/inplace-pkg-config => none
# cabal-configure (for _build/stage0/ghc/setup-config)
0;Running for 9m36s [13791/14053], predicted 39s (93%)# cabal-autogen (for _build/stage0/ghc/build/ghc/autogen/cabal_macros.h)
| Run Ghc FindHsDependencies (Stage0 InTreeLibs): ghc/Main.hs => _build/stage0/ghc/.dependencies.mk
| Remove file _build/stage0/ghc/.dependencies.mk.bak
| Run Ghc CompileHs (Stage0 InTreeLibs): ghc/Main.hs => _build/stage0/ghc/build/Main.o
| Run Ghc LinkHs (Stage0 InTreeLibs): _build/stage0/ghc/build/Main.o => _build/stage0/bin/ghc
0;Running for 9m41s [13808/14068], predicted 38s (93%)Command line: /nix/store/zn49dy0gv3i5nwmisx3jy80pyhfqjnza-ghc-binary-9.6.7/bin/ghc -Wall -Wcompat -hisuf hi -osuf o -hcsuf hc -static -hide-all-packages -no-user-package-db '-package-env -' '-package-db _build/stage0/lib/package.conf.d' '-this-unit-id ghc-bin-9.8.4-f316' '-package-id array-0.5.8.0' '-package-id base-4.18.3.0' '-package-id bytestring-0.12.1.0-a6b2' '-package-id containers-0.6.8-cafd' '-package-id directory-1.3.8.5-2d51' '-package-id filepath-1.4.301.0-74bc' '-package-id ghc-9.8.4-8670' '-package-id ghc-boot-9.8.4-4bf8' '-package-id process-1.6.25.0-7cbc' '-package-id transformers-0.6.1.0-1e91' '-package-id unix-2.8.6.0-4c57' -i -i/build/ghc-9.8.4-source/_build/stage0/ghc/build -i/build/ghc-9.8.4-source/_build/stage0/ghc/build/ghc/autogen -i/build/ghc-9.8.4-source/ghc -I_build/stage0/ghc/build -I/build/ghc-9.8.4-source/compiler -I/build/ghc-9.8.4-source/_build/stage0/compiler/build -I/build/ghc-9.8.4-source/libraries/process/include -I/build/ghc-9.8.4-source/_build/stage0/libraries/process/build/include -I/nix/store/r1mb8xq7b5pn66ir1rq3v7p675hrdf0n-libffi-3.5.1-dev/include -I/build/ghc-9.8.4-source/libraries/directory -I/build/ghc-9.8.4-source/_build/stage0/libraries/directory/build -I/build/ghc-9.8.4-source/libraries/unix/include -I/build/ghc-9.8.4-source/_build/stage0/libraries/unix/build/include -I/build/ghc-9.8.4-source/libraries/time/lib/include -I/build/ghc-9.8.4-source/_build/stage0/libraries/time/build/lib/include -I/build/ghc-9.8.4-source/libraries/containers/containers/include -I/build/ghc-9.8.4-source/_build/stage0/libraries/containers/containers/build/include -I/build/ghc-9.8.4-source/libraries/bytestring/include -I/build/ghc-9.8.4-source/_build/stage0/libraries/bytestring/build/include -I/nix/store/zn49dy0gv3i5nwmisx3jy80pyhfqjnza-ghc-binary-9.6.7/lib/ghc-9.6.7/lib/x86_64-linux-ghc-9.6.7/base-4.18.3.0/include -I/nix/store/zn49dy0gv3i5nwmisx3jy80pyhfqjnza-ghc-binary-9.6.7/lib/ghc-9.6.7/lib/x86_64-linux-ghc-9.6.7/ghc-bignum-1.3/include -I/nix/store/zn49dy0gv3i5nwmisx3jy80pyhfqjnza-ghc-binary-9.6.7/lib/ghc-9.6.7/lib/x86_64-linux-ghc-9.6.7/rts-1.0.2/include -optP-include -optP_build/stage0/ghc/build/ghc/autogen/cabal_macros.h -outputdir _build/stage0/ghc/build -fdiagnostics-color=always -Wall -Wnoncanonical-monad-instances -Wnoncanonical-monoid-instances -rtsopts=all '-with-rtsopts=-K512M -H -I5 -T' -threaded -XHaskell2010 -XNoImplicitPrelude -XScopedTypeVariables -XBangPatterns -no-auto-link-packages -rtsopts -optc-Wno-error=inline _build/stage0/ghc/build/Main.o -o _build/stage0/bin/ghc -O -H64m -O -I_build/stage0/compiler/build
===> Command failed with error code: 1
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/zn49dy0gv3i5nwmisx3jy80pyhfqjnza-ghc-binary-9.6.7/lib/ghc-9.6.7/lib/../lib/x86_64-linux-ghc-9.6.7/rts-1.0.2/libHSrts-1.0.2_thr.a(Globals.thr_o):(.bss+0x0): multiple definition of `ghc_unique_counter64'; _build/stage0/lib/../lib/x86_64-linux-ghc-9.6.7/ghc-9.8.4-8670/libHSghc-9.8.4-8670.a(genSym.o):(.bss+0x0): first defined here
collect2: error: ld returned 1 exit status
`gcc' failed in phase `Linker'. (Exit code: 1)
```

We have multiple different options here:
- Keep everything mostly as-is and only change the bootstrap for darwin to source-built 9.6.7 (only the first commit), or
- Package `ghc967Binary` for darwin only and use that for bootstrap, but keep `ghc963Binary` elsewhere, or
- Try to figure out what went wrong there with the Linux builds and use `ghc967Binary` consistently.

WDYT?
