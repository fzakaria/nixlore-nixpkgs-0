From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Wed, 16 Sep 2026 08:27:09 +0000
Message-ID: <563394.rc4023999530@nixpkgs.nixlore.dev>
In-Reply-To: <563394.rc4023813668@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.rc4023813668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4023999530
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

Counter example:
```
$ cat "$(nix-build --no-out-link --expr 'with import <nixpkgs> {}; runCommand "identify-sandbox-sh" {} "readlink -f /bin/sh > $out; grep -aoE \"BusyBox v[0-9.]+\" /bin/sh >> $out"')"
this derivation will be built:
  /nix/store/rdi84hgiw4vy3chh0qp6d01bh6npqb1l-identify-sandbox-sh.drv
building '/nix/store/rdi84hgiw4vy3chh0qp6d01bh6npqb1l-identify-sandbox-sh.drv'...
/bin/sh
BusyBox v1.37.0
```
Ref: https://github.com/NixOS/nixpkgs/blob/b1b875982b17dabde9b4a37f3e229e74913e6db3/pkgs/tools/package-management/nix/modular/src/libstore/package.nix#L34
