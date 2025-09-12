From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Fri, 12 Sep 2025 01:12:33 +0000
Message-ID: <439258.c3283204580@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3283204580
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short update: I've managed to cross-compile `haskell.compiler.ghc94` to static `powerpc64-unknown-linux-musl` by backporting some patches to 9.4 and using `crossSystem = (import ./lib).systems.examples.ppc64-musl // { isStatic = true; }`. Copied the closure over aaaaand…

```
puna@Yubel ~/D/nixpkgs (fix/nix-power-cross-gold)> /nix/store/j5n2djl3x29aa17srzjd5xcfwwyffv60-ghc-musl-static-powerpc64-unknown-linux-musl-9.4.8/bin/ghc
ghc: no input files
Usage: For basic information, try the `--help' option.
puna@Yubel ~/D/nixpkgs (fix/nix-power-cross-gold) [1]> /nix/store/j5n2djl3x29aa17srzjd5xcfwwyffv60-ghc-musl-static-powerpc64-unknown-linux-musl-9.4.8/bin/ghc --help
fish: Job 1, '/nix/store/j5n2djl3x29aa17srzjd…' terminated by signal SIGSEGV (Address boundary error)
```

*Partial success*? At least it doesn't *completely* refuse to do anything I guess.

I'll test if cross-compiled glibc ELFv1 GHC executes fine, to check whether the cross-compilation in general is breaking something, or if I need to dig deeper into the commit history and backport other things for ELFv2 / musl. It's also possible that big-endian ELFv2 is [still just mysteriously cursed in Nixpkgs](https://github.com/NixOS/nixpkgs/pull/295906#issuecomment-2057747169) and failing on us here, in which case we might not want to rely on it to this degree. Meh…

Edit: Same issue with glibc ELFv1:

```
puna@Yubel ~ [1]> /nix/store/v07qk0rhsrkf6cckf9d7114iznqfljsa-ghc-powerpc64-unknown-linux-gnuabielfv1-9.4.8/bin/ghc --help
fish: Job 1, '/nix/store/v07qk0rhsrkf6cckf9d7…' terminated by signal SIGSEGV (Address boundary error)
```

*Hmm…*

Edit 2: No matter what target I try or what patches I do / don't apply, the cross-compiled GHC segfaults.

```
Thread 1 "ghc" received signal SIGSEGV, Segmentation fault.
0x00003fffe484b33c in stg_ap_pp_fast () from /nix/store/v07qk0rhsrkf6cckf9d7114iznqfljsa-ghc-powerpc64-unknown-linux-gnuabielfv1-9.4.8/lib/ghc-9.4.8/bin/../rts/libHSrts_thr-ghc9.4.8.so
(gdb) bt
#0  0x00003fffe484b33c in stg_ap_pp_fast () from /nix/store/v07qk0rhsrkf6cckf9d7114iznqfljsa-ghc-powerpc64-unknown-linux-gnuabielfv1-9.4.8/lib/ghc-9.4.8/bin/../rts/libHSrts_thr-ghc9.4.8.so
#1  0x00003ffff16e2f88 in .ghc_GHCziDriverziCmdLine_errorsToGhcException_entry () from /nix/store/v07qk0rhsrkf6cckf9d7114iznqfljsa-ghc-powerpc64-unknown-linux-gnuabielfv1-9.4.8/lib/ghc-9.4.8/bin/../ghc-9.4.8/libHSghc-9.4.8-ghc9.4.8.so
#2  0x00003fffe47efd38 in schedule () from /nix/store/v07qk0rhsrkf6cckf9d7114iznqfljsa-ghc-powerpc64-unknown-linux-gnuabielfv1-9.4.8/lib/ghc-9.4.8/bin/../rts/libHSrts_thr-ghc9.4.8.so
Backtrace stopped: Cannot access memory at address 0x3fffe4ecef1150
```

I'll try "stealing" the GHC from Debian then…
