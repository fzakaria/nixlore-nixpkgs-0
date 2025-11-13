From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross: Add 64-bit big-endian POWER
Date: Thu, 13 Nov 2025 23:09:52 +0000
Message-ID: <443234.c3530112522@nixpkgs.nixlore.dev>
In-Reply-To: <443234@nixpkgs.nixlore.dev>
References: <443234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443234#issuecomment-3530112522
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think ghc*.hello should work

`elfv1` builds and I can run it with `$(nix-build -A qemu)/bin/qemu-ppc64`, the other ones fail while building the cross compiling ghc

Looks similar to your _Glibc ELFv2_ issues above
```
$ nix-build -A pkgsCross.ppc64-elfv1.haskellPackages.hello
/nix/store/rmqhvzgkjj6fxgvgvqmf3dy7fhvkfmhv-hello-powerpc64-unknown-linux-gnuabielfv1-1.0.0.2

$ nix-build -A pkgsCross.ppc64-elfv2.haskellPackages.hello
Command line: _build/stage0/bin/powerpc64-unknown-linux-gnuabielfv2-ghc -Wall -Wcompat -hisuf p_hi -osuf p_o -hcsuf p_hc -static -prof -hide-all-packages -no-user-package-db '-package-env -' '-package-db _build/stage1/inplace/package.conf.d' '-this-unit-id ghc-prim-0.11.0-c1f3' '-package-id rts-1.0.2' -i -i/build/ghc-9.8.4-source/_build/stage1/libraries/ghc-prim/build -i/build/ghc-9.8.4-source/_build/stage1/libraries/ghc-prim/build/autogen -i/build/ghc-9.8.4-source/libraries/ghc-prim -Irts/include -I_build/stage1/libraries/ghc-prim/build -I/nix/store/kh15qyzvgwpa5cjh3dczkrvjba09qqq5-numactl-powerpc64-unknown-linux-gnuabielfv2-2.0.18-dev/include -I/nix/store/zc9jq1yhd7f7zwgfh4pp8050p7kdh747-libffi-powerpc64-unknown-linux-gnuabielfv2-3.5.1-dev/include -I/build/ghc-9.8.4-source/rts/include -I/build/ghc-9.8.4-source/_build/stage1/rts/build/include -optP-include -optP_build/stage1/libraries/ghc-prim/build/autogen/cabal_macros.h -outputdir _build/stage1/libraries/ghc-prim/build -fdiagnostics-color=always -this-unit-id ghc-prim -XHaskell2010 -no-global-package-db -package-db=/build/ghc-9.8.4-source/_build/stage1/inplace/package.conf.d -ghcversion-file=rts/include/ghcversion.h -ghcversion-file=rts/include/ghcversion.h -Wnoncanonical-monad-instances -optc-Wno-error=inline -c libraries/ghc-prim/GHC/Types.hs -o _build/stage1/libraries/ghc-prim/build/GHC/Types.p_o -fsplit-sections -O -H64m -O2 -haddock -fPIC -fexternal-dynamic-refs -Wno-deprecated-flags -Wno-trustworthy-safe
===> Command failed with error code: 1
/nix/store/s8jpc5gis5vkdwws88k7385il7xyvmk5-powerpc64-unknown-linux-gnuabielfv2-binutils-2.44/bin/powerpc64-unknown-linux-gnuabielfv2-ld.gold: error: /build/ghc50384_0/ghc_5.p_o: ABI version 2 is not compatible with ABI version 1 output
`powerpc64-unknown-linux-gnuabielfv2-ld.gold' failed in phase `Merge objects'. (Exit code: 1)

$ nix-build -A pkgsCross.ppc64-musl.haskellPackages.hello
Command line: _build/stage0/bin/powerpc64-unknown-linux-musl-ghc -Wall -Wcompat -hisuf p_hi -osuf p_o -hcsuf p_hc -static -prof -hide-all-packages -no-user-package-db '-package-env -' '-package-db _build/stage1/inplace/package.conf.d' '-this-unit-id ghc-prim-0.11.0-c1f3' '-package-id rts-1.0.2' -i -i/build/ghc-9.8.4-source/_build/stage1/libraries/ghc-prim/build -i/build/ghc-9.8.4-source/_build/stage1/libraries/ghc-prim/build/autogen -i/build/ghc-9.8.4-source/libraries/ghc-prim -Irts/include -I_build/stage1/libraries/ghc-prim/build -I/nix/store/pwjnbwn7nw6xhvrlc886a7g9325772dc-numactl-powerpc64-unknown-linux-musl-2.0.18-dev/include -I/nix/store/7h3s5avyxd0dw122z7brmngjcxil4b9p-libffi-powerpc64-unknown-linux-musl-3.5.1-dev/include -I/build/ghc-9.8.4-source/rts/include -I/build/ghc-9.8.4-source/_build/stage1/rts/build/include -optP-include -optP_build/stage1/libraries/ghc-prim/build/autogen/cabal_macros.h -outputdir _build/stage1/libraries/ghc-prim/build -fdiagnostics-color=always -this-unit-id ghc-prim -XHaskell2010 -no-global-package-db -package-db=/build/ghc-9.8.4-source/_build/stage1/inplace/package.conf.d -ghcversion-file=rts/include/ghcversion.h -ghcversion-file=rts/include/ghcversion.h -Wnoncanonical-monad-instances -optc-Wno-error=inline -c libraries/ghc-prim/GHC/Types.hs -o _build/stage1/libraries/ghc-prim/build/GHC/Types.p_o -fsplit-sections -O -H64m -O2 -haddock -fPIC -fexternal-dynamic-refs -Wno-deprecated-flags -Wno-trustworthy-safe
===> Command failed with error code: 1
/nix/store/sw4y4qs45mss9wcqlzlb4n7rdzz23wm2-powerpc64-unknown-linux-musl-binutils-2.44/bin/powerpc64-unknown-linux-musl-ld: /build/ghc51228_0/ghc_5.p_o: ABI version 2 is not compatible with ABI version 1 output
/nix/store/sw4y4qs45mss9wcqlzlb4n7rdzz23wm2-powerpc64-unknown-linux-musl-binutils-2.44/bin/powerpc64-unknown-linux-musl-ld: failed to merge target specific data of file /build/ghc51228_0/ghc_5.p_o
`powerpc64-unknown-linux-musl-ld' failed in phase `Merge objects'. (Exit code: 1)
```
