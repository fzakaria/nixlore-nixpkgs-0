From: "aquanjsw" <aquanjsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `rust-jemalloc-sys`: fix soname conflict with system-wide `jemalloc`
Date: Thu, 24 Sep 2026 00:41:34 +0000
Message-ID: <550516.c5805370410@nixpkgs.nixlore.dev>
In-Reply-To: <550516@nixpkgs.nixlore.dev>
References: <550516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550516#issuecomment-5805370410
X-GitHub-Login: aquanjsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr impacts 50k+ packages, so I've only test some of them ~(with #551961 cherry-picked)~:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550516 --package yazi --package ruff`
Commit: `68679f3813d6858dba97e2a9ca6b74afa9511331`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ruff
- yazi

Fix verification example:

_without this patch_
```
> readelf -d (which ruff) | grep NEEDED
 0x0000000000000001 (NEEDED)             Shared library: [libjemalloc.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
```
_with this patch_
```
$ readelf -d ./results/ruff-x86_64-linux/bin/ruff | grep NEEDED
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
```
