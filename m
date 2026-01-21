From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9123: Don't apply backported ppc64 ELFv1 patch
Date: Wed, 21 Jan 2026 16:28:25 +0000
Message-ID: <482251.c3779413252@nixpkgs.nixlore.dev>
In-Reply-To: <482251@nixpkgs.nixlore.dev>
References: <482251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482251#issuecomment-3779413252
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.ppc64-elfv1.haskell.packages.ghc9123.hello` seems borked:

```
# cabal-configure (for _build/stage1/rts/setup-config)
Configuring rts-1.0.2...
Error: [Cabal-1008]
The program 'ghc' version >=7.0.1 is required but the version of /build/ghc-9.12.3-source/_build/stage0/bin/powerpc64-unknown-linux-gnuabielfv1-ghc could not be determined.

ExitFailure 1
Build failed.
```

But this seems to be neither the only version, nor the [only](https://hydra.nixos.org/build/318239186) [cross](https://hydra.nixos.org/build/318239143) [situation/target](https://hydra.nixos.org/build/318240085) with this kind of error:

```
↪ file /nix/var/nix/b/0jwhn56vh60801arpnvcvpz063/b/ghc-9.12.3-source/_build/stage0/bin/powerpc64-unknown-linux-gnuabielfv1-ghc
/nix/var/nix/b/0jwhn56vh60801arpnvcvpz063/b/ghc-9.12.3-source/_build/stage0/bin/powerpc64-unknown-linux-gnuabielfv1-ghc: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped

↪ /nix/var/nix/b/0jwhn56vh60801arpnvcvpz063/b/ghc-9.12.3-source/_build/stage0/bin/powerpc64-unknown-linux-gnuabielfv1-ghc
/nix/var/nix/b/0jwhn56vh60801arpnvcvpz063/b/ghc-9.12.3-source/_build/stage0/bin/powerpc64-unknown-linux-gnuabielfv1-ghc: error while loading shared libraries: /nix/store/9wfixkvsljqsj30d0yf7wr5v3mkwnfcl-libffi-powerpc64-unknown-linux-gnuabielfv1-3.5.2/lib/libffi.so.8: ELF file data encoding not little-endian

↪ file (realpath /nix/store/9wfixkvsljqsj30d0yf7wr5v3mkwnfcl-libffi-powerpc64-unknown-linux-gnuabielfv1-3.5.2/lib/libffi.so.8)
/nix/store/9wfixkvsljqsj30d0yf7wr5v3mkwnfcl-libffi-powerpc64-unknown-linux-gnuabielfv1-3.5.2/lib/libffi.so.8.2.0: ELF 64-bit MSB shared object, 64-bit PowerPC or cisco 7500, Power ELF V1 ABI, version 1 (SYSV), dynamically linked, not stripped
```

So this might need a more general fix somewhere… But this PR should be fine for now ig.
