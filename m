From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:41:55 +0000
Message-ID: <437723.rc2402986943@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402986943
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
> @@ -0,0 +1,105 @@
> [...]
> +    if [[ -d nsight-compute ]]; then
> +      nixLog "Lifting components of Nsight Compute to the top level"
> +      mv -v nsight-compute/*/* .
> +      nixLog "Removing empty directories"
> +      rmdir -pv nsight-compute/*
> +    fi
> +
> +    rm -rf host/${archDir}/Mesa/

Add nixLog and make verbose
