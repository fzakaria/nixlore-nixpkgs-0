From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Wed, 16 Sep 2026 08:21:48 +0000
Message-ID: <563394.rc4023958084@nixpkgs.nixlore.dev>
In-Reply-To: <563394.rc4023813668@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.rc4023813668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4023958084
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

It's just a feature of the bash package itself (in nixpkgs): `sh` is a symlink to `bash`:

```
$ ls -l /bin/sh
lrwxrwxrwx 1 root root 74 Sep 16 09:57 /bin/sh -> /nix/store/2ndah67h0z5m31v2wkdmg2md4380ggr5-bash-interactive-5.3p15/bin/sh
~ $ ls -l /nix/store/2ndah67h0z5m31v2wkdmg2md4380ggr5-bash-interactive-5.3p15/bin
total 1196
-r-xr-xr-x 1 root root 1213640 Jan  1  1970 bash
-r-xr-xr-x 1 root root    6874 Jan  1  1970 bashbug
lrwxrwxrwx 1 root root       4 Jan  1  1970 sh -> bash
$ ls -l /nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh
lrwxrwxrwx 1 root root 4 Jan  1  1970 /nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh -> bash
```

The symlink is created in the `postInstall` phase of the `bash` package and I don't see any obvious conditionals around it, so you'd have to resort to `overrideAttrs` or something. But why would you want to?
