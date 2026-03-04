From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv on riscv64-linux
Date: Wed, 04 Mar 2026 03:09:46 +0000
Message-ID: <460825.c3994959331@nixpkgs.nixlore.dev>
In-Reply-To: <460825@nixpkgs.nixlore.dev>
References: <460825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460825#issuecomment-3994959331
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting a related failure on nixos-unstable (emulated riscv64-linux via QEMU binfmt on x86_64). Same bootstrap tools derivation.

In my case the bootstrap-tools unpack itself works, but then building `xgcc-15.2.0` fails at `configure-target-libgcc`. The freshly built GCC 15 emits assembly using zca/zcd sub-extensions, and the bootstrap assembler (binutils from the GCC 13.2.0 era tarball) doesn't recognize them:

```
Error: rv64imafdc_zicsr_zifencei_zmmul_zca_zcd: unknown prefixed ISA extension `zca'
/nix/var/nix/builds/.../ccicpQaf.s:3: Error: rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0_zmmul1p0_zca1p0_zcd1p0: unknown prefixed ISA extension `zca'
```

The configure script tries to compile a trivial test program with xgcc and the assembler rejects it.

The root cause: GCC 15 implies `zca` from C by default (see gcc-patches ["c implies zca, and conditionally zcf & zcd"](https://gcc.gnu.org/pipermail/gcc-patches/2024-July/656438.html)), but the bootstrap binutils predates Zc* support which landed in binutils mid-2023 (https://sourceware.org/pipermail/binutils-cvs/2023-July/062403.html).

The bootstrap tarballs need regenerating with a binutils that supports Zc*. PR #494106 would also fix this if it lands.
