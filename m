From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Wed, 16 Sep 2026 10:08:20 +0000
Message-ID: <563394.rc4024818839@nixpkgs.nixlore.dev>
In-Reply-To: <563394.rc4023813668@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.rc4023813668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4024818839
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

My standpoint is that changing the shebang is necessary for **actual correctness** because the only reason that this script works sometimes at all is that bash is very lenient about its POSIX-compliance and will still interpret `(())` as arithmetic evaluation whereas it actually would need to interpret this as two nested subshells in POSIX mode.

Sure, patchShebangs will make sure that sh becomes an sh that is bash but then we rely on something that feels pretty implicit.

As an example, I have `shfmt` hooked into my editor and was confused at first when editing the wrapper script that these lines where reformatted to `( ($#) )` because the shebang makes shfmt eval the file as strictly POSIX.
