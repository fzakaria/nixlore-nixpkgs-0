From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Tue, 09 Sep 2025 11:49:35 +0000
Message-ID: <439258.c3270324707@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3270324707
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Gave `pkgsStatic.haskell.compiler.ghc94` a try last night:
> 
> Does it work without `pkgsStatic`, i.e. just a cross GHC 9.4.8? (`pkgsCross` and `pkgsStatic` don’t nest well, IIRC, but not sure if that’s how you were doing it.)

Sorry, maybe not clear enough: That was *just* `pkgsStatic.haskell.compiler.ghc94` - no cross to another architecture involved.

Trying to cross-compile to (still dynamically-linked) `ppc64-musl` (even with #440746) fails due to ABI mismatches:

```
ghc-musl> /nix/store/1mcdvdnvna97i67a9d499abs6f9pl73k-powerpc64-unknown-linux-musl-binutils-2.44/bin/powerpc64-unknown-linux-musl-ld: rts/dist-install/build/StgCRun.dyn_o .opd not allowed in ABI version 2
ghc-musl> /nix/store/1mcdvdnvna97i67a9d499abs6f9pl73k-powerpc64-unknown-linux-musl-binutils-2.44/bin/powerpc64-unknown-linux-musl-ld: rts/dist-install/build/StgCRun.dyn_o: error adding symbols: bad value
ghc-musl> collect2: error: ld returned 1 exit status
ghc-musl> `powerpc64-unknown-linux-musl-cc' failed in phase `Linker'. (Exit code: 1)
ghc-musl> make[1]: *** [rts/ghc.mk:353: rts/dist-install/build/libHSrts-ghc9.4.8.so] Error 10m
[...]
ghc-musl> /nix/store/1mcdvdnvna97i67a9d499abs6f9pl73k-powerpc64-unknown-linux-musl-binutils-2.44/bin/powerpc64-unknown-linux-musl-ld: /build/ghc87098_0/ghc_5.p_o: ABI version 2 is not compatible with ABI version 1 output
ghc-musl> /nix/store/1mcdvdnvna97i67a9d499abs6f9pl73k-powerpc64-unknown-linux-musl-binutils-2.44/bin/powerpc64-unknown-linux-musl-ld: failed to merge target specific data of file /build/ghc87098_0/ghc_5.p_o
ghc-musl> `powerpc64-unknown-linux-musl-ld' failed in phase `Merge objects'. (Exit code: 1)00m
ghc-musl> make[1]: *** [libraries/ghc-prim/ghc.mk:4: libraries/ghc-prim/dist-install/build/GHC/Types.p_o] Error 1
```

Looks like ELFv2 on big-endian POWER is supported in the *current* source of GHC, I can try to backport some patches to allow for this to work on 9.4. I imagine this only requires some changes to make it use the same ABI-related code paths as powerpc64le.

> Take a look at `pkgs/top-level/release-cross.nix`. The toolchains are built for AArch64 too, I’m pretty sure. There is a lot of pretty useless ancient nonsense in there; I’m sure adding something that is actively being worked on would be more than welcome.

Thanks for the pointer! Will work on that.
