From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llrCUDA: init at 4.0.0
Date: Thu, 26 Mar 2026 22:48:54 +0000
Message-ID: <491184.rc2998087293@nixpkgs.nixlore.dev>
In-Reply-To: <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
References: <491184@nixpkgs.nixlore.dev> <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491184#discussion_r2998087293
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llrCUDA/package.nix b/pkgs/by-name/ll/llrCUDA/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    cudaPackages.libcufft
> +    cudaPackages.cuda_cccl
> +  ];
> +
> +  NIX_LDFLAGS = "-L${gmp}/lib -L${cudaPackages.cuda_cudart}/lib";
> +
> +  makeFlags = [
> +    "CUDA_PATH=${cudaPackages.cudatoolkit}"

Using `cudatoolkit` is heavily discouraged, as it's basically bloated for nothing.
Have you tried without setting  `CUDA_PATH`?

If it doesn't work, you can create a `cuda-redist` derivation like in https://github.com/NixOS/nixpkgs/blob/c207940c56176cf7b7d5b523a86a2cfb364b9957/pkgs/development/python-modules/cuda-bindings/default.nix#L84-L93 for example.
