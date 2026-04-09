From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.lightgbm: fix builds
Date: Thu, 09 Apr 2026 22:49:55 +0000
Message-ID: <507972.rc3061083355@nixpkgs.nixlore.dev>
In-Reply-To: <507972.rc3052481225@nixpkgs.nixlore.dev>
References: <507972@nixpkgs.nixlore.dev> <507972.rc3052481225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507972#discussion_r3061083355
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -82,6 +82,9 @@ buildPythonPackage rec {
>        cudaPackages.cuda_cudart
>      ];
>  
> +  # build fails otherwise
> +  env.NVCC_APPEND_FLAGS = lib.optionalString cudaSupport "-std=c++14";

> Nit: `env = optionalAttrs ...` keeps the cpu-only hash fixed..

As discussed elsewhere, an optional `(lib.cmakeFeature "CMAKE_CUDA_STANDARD" "14")` also fixes the builds, and also keeps the hash in the cpu-only case.
