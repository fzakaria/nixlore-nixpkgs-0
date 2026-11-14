From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.7.0 -> 1.8.0
Date: Sat, 14 Nov 2026 17:23:05 +0000
Message-ID: <570639.c6881386978@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-6881386978
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` brings me here. Seems like this borked cross-compilation of the Linux kernel to a target with a different endianness than the `buildPlatform`:

```
  BTFIDS  vmlinux.unstripped
libbpf: Can't load BTF with non-native endianness due to unsupported header length 32
FAILED: load BTF from vmlinux.unstripped: Operation not supported
make[2]: *** [../scripts/Makefile.vmlinux:72: vmlinux.unstripped] Error 255
```

Breaks `pkgsCross.ppc64-*.linux*` from a little-endian platform. (`pkgsCross.s390x.linux*` and `pkgsCross.mips64-linux-gnuabi64.linux*`, etc are extra-broken with this too, but they already had issues with their kernel `target` defaults)

(cross to POWER is extra-borked since https://github.com/NixOS/nixpkgs/pull/571142, #587397 helps with that)
