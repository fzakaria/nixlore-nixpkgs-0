From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: inject absolute path to clang++ instead of $CXX, cleanup
Date: Sun, 11 Jan 2026 22:08:44 +0000
Message-ID: <479031.rc2680388188@nixpkgs.nixlore.dev>
In-Reply-To: <479031.patch.39c514478819@nixpkgs.nixlore.dev>
References: <479031@nixpkgs.nixlore.dev> <479031.patch.39c514478819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479031#discussion_r2680388188
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -56,7 +57,7 @@ let
>          --replace-fail "nanobind==2.10.2" "nanobind"
>  
>        substituteInPlace mlx/backend/cpu/jit_compiler.cpp \
> -        --replace-fail "g++" "$CXX"
> +        --replace-fail "g++" "${lib.getExe' stdenv.cc "clang++"}"

This is correct for darwin.

If the package is ever enabled for Linux, this will deviate from upstream (that uses GNU g++ for cpu builds). While this is theoretical at the moment, we could improve on it a bit by using `c++` (which is a symlink to either `clang++` or `g++`, depending on the stdenv used) here.
