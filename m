From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.uv`
Date: Wed, 27 Aug 2025 20:22:27 +0000
Message-ID: <437625.c3229633287@nixpkgs.nixlore.dev>
In-Reply-To: <437625@nixpkgs.nixlore.dev>
References: <437625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437625#issuecomment-3229633287
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compiling from x86_64-linux to gnu32 confirmed working:

```
➜  ~ nix build github:NixOS/nixpkgs/nixos-unstable#pkgsCross.gnu32.uv
➜  ~ ls result/bin/
uv  uvx
➜  ~ file result/bin/uv
result/bin/uv: ELF 32-bit LSB pie executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/c90q1zw975pp1cxwx1s1y4znhcn53psm-glibc-i686-unknown-linux-gnu-2.40-66/lib/ld-linux.so.2, for GNU/Linux 3.10.0, not stripped
➜  ~ result/bin/uv --version
uv 0.8.6
```

Building uv with a 32 bit compiler is impossible, so the right course of action would be setting `meta.broken = stdenv.buildPlatform.is32Bit;` just like the [Firefox package already does](https://github.com/NixOS/nixpkgs/blob/a0a7a1317e1868461316009bb2f52dbf3819eb0f/pkgs/applications/networking/browsers/firefox/packages/firefox.nix#L24) for example.
