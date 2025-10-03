From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:27:59 +0000
Message-ID: <437723.rc2402933664@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.b854a35c62fd@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.b854a35c62fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402933664
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nccl-tests.nix b/pkgs/development/cuda-modules/packages/nccl-tests.nix
> @@ -2,29 +2,35 @@
> [...]
> +  __structuredAttrs = true;
> +  strictDeps = true;
>  
> +  # NOTE: Depends on the CUDA package set, so use cudaNamePrefix.
> +  name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
>    pname = "nccl-tests";
> -  version = "2.15.0";
> +  version = "2.14.1";

This should be fixed. The FOD prevents us from noticing this change because we don't explicitly provide the `name` attribute for `src` using something like `rev`.
