From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Wed, 16 Sep 2026 08:04:05 +0000
Message-ID: <563394.rc4023813668@nixpkgs.nixlore.dev>
In-Reply-To: <563394.patch.c37c7bbcdb0d@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.patch.c37c7bbcdb0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4023813668
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

This is not necessary, for nixpkgs, sh is also bash:

```
$ /nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh -c help
GNU bash, version 5.3.15(1)-release (x86_64-pc-linux-gnu)
[...]
```

Edit: that is the shell in the shebang of `clang-tidy` if I add `bashNonInteractive` to the `buildInputs`.
