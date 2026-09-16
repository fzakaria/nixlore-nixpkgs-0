From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Wed, 16 Sep 2026 09:20:26 +0000
Message-ID: <563394.rc4024424819@nixpkgs.nixlore.dev>
In-Reply-To: <563394.rc4023813668@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev> <563394.rc4023813668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#discussion_r4024424819
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang-tools/wrapper b/pkgs/development/compilers/llvm/common/clang-tools/wrapper
> @@ -1,4 +1,4 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

Ahh, now I see what you mean (I hope).

If `strictDeps` are enabled, [the build paths are no longer automagically added to the `HOST_PATH`](https://github.com/NixOS/nixpkgs/blob/98080383d3acc152ab7a7bd20d7678a8ca40c884/pkgs/stdenv/generic/setup.sh#L600-L614), so now we need to explicitly add some bash to `buildInputs` [for it to be available for `patchShebangs`](https://github.com/NixOS/nixpkgs/blob/98080383d3acc152ab7a7bd20d7678a8ca40c884/pkgs/build-support/setup-hooks/patch-shebangs.sh#L81-L87).
