From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:10:07 +0000
Message-ID: <437723.rc2402880932@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.ef442c3958be@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.ef442c3958be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402880932
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
> @@ -0,0 +1,174 @@
> [...]
> +        ++ lib.optionals (cudaAtLeast "12.5") [ "nvvm" ]
> +      );
> +      newNvvmDir = ''''${!outputBin:?}/nvvm'';
> +    in
> +    lib.optionalString finalAttrs.finalPackage.meta.available (
> +      # From CUDA 13.0, NVVM is available as a separate library and not bundled in the NVCC redist.
> +      lib.optionalString (cudaOlder "13.0") ''
> +        moveToOutput "nvvm" "''${!outputBin:?}"

Add a `nixLog` line
