From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlx: inject absolute path to clang++ instead of $CXX, cleanup
Date: Sun, 11 Jan 2026 22:34:22 +0000
Message-ID: <479031.rc2680425728@nixpkgs.nixlore.dev>
In-Reply-To: <479031.rc2680388188@nixpkgs.nixlore.dev>
References: <479031@nixpkgs.nixlore.dev> <479031.rc2680388188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479031#discussion_r2680425728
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

I thought so too. But now I am not sure it's **inherently** darwin specific. I see upstream builds it in their CI for linux (cpu) and CUDA. ROCm backend is being discussed.

---

Thanks.
