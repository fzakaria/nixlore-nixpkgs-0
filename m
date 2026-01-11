From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: inject absolute path to clang++ instead of $CXX, cleanup
Date: Sun, 11 Jan 2026 22:31:56 +0000
Message-ID: <479031.rc2680422095@nixpkgs.nixlore.dev>
In-Reply-To: <479031.rc2680388188@nixpkgs.nixlore.dev>
References: <479031@nixpkgs.nixlore.dev> <479031.rc2680388188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479031#discussion_r2680422095
X-GitHub-Login: GaetanLepage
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

True, but as `mlx` is a darwin-specific package by nature, I guess that we should be fine.

EDIT: I decided to go for your suggestion and use `c++` :)
