From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: fix `cmake-4` build
Date: Wed, 05 Nov 2025 21:52:08 +0000
Message-ID: <457462.rc2496303501@nixpkgs.nixlore.dev>
In-Reply-To: <457462.patch.806d24f4b219@nixpkgs.nixlore.dev>
References: <457462@nixpkgs.nixlore.dev> <457462.patch.806d24f4b219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457462#discussion_r2496303501
X-GitHub-Login: midchildan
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

Perhaps we should add `-DCMAKE_POLICY_VERSION_MINIMUM=3.10` to `cmakeFlags` instead of patching. The variable seems to be provided by cmake for use by downstream packagers.

From the cmake doc:

> Added in version 4.0.
> Specify a minimum [Policy Version](https://cmake.org/cmake/help/latest/command/cmake_minimum_required.html#policy-version) for a project without modifying its calls to [cmake_minimum_required(VERSION)](https://cmake.org/cmake/help/latest/command/cmake_minimum_required.html#command:cmake_minimum_required) and [cmake_policy(VERSION)](https://cmake.org/cmake/help/latest/command/cmake_policy.html#version).

https://cmake.org/cmake/help/latest/variable/CMAKE_POLICY_VERSION_MINIMUM.html
