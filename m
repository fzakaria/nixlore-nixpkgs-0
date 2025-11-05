From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: fix `cmake-4` build
Date: Wed, 05 Nov 2025 21:55:22 +0000
Message-ID: <457462.rc2496311693@nixpkgs.nixlore.dev>
In-Reply-To: <457462.rc2496303501@nixpkgs.nixlore.dev>
References: <457462@nixpkgs.nixlore.dev> <457462.rc2496303501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457462#discussion_r2496311693
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arc_unpacker/package.nix b/pkgs/by-name/ar/arc_unpacker/package.nix
> @@ -43,6 +43,11 @@ stdenv.mkDerivation {
>      cp ${catch2}/include/catch2/catch.hpp tests/test_support/catch.h
>      sed '1i#include <limits>' -i src/dec/eagls/pak_archive_decoder.cc # gcc12
>      sed '1i#include <vector>' -i src/flow/cli_facade.h # gcc14
> +
> +    # cmake-4 support
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 2.8.8)' \
> +      'cmake_minimum_required(VERSION 3.10)'

That won't fail if upstream changes cmake minimum version, using upstream patches or substituteInPlace is preferred because it will fail and need to be removed cleanly on updates. See the whole explanation here: https://github.com/NixOS/nixpkgs/issues/445447
