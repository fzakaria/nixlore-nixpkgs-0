From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:39:54 +0000
Message-ID: <437723.rc2402981642@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.c71700689bd1@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.c71700689bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402981642
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudatoolkit.nix b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
> @@ -73,8 +72,9 @@ symlinkJoin rec {
>      };
>    };
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Wrapper substituting the deprecated runfile-based CUDA installation";
> -    license = licenses.nvidiaCuda;
> +    license = lib.licenses.nvidiaCudaRedist;

Licenses should really be the licenses of all the packages involved.
