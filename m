From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:30:34 +0000
Message-ID: <437723.rc2402942444@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.909949ced661@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.909949ced661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402942444
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
> @@ -2,93 +2,119 @@
> [...]
>    ];
>  
>    enableParallelBuilding = true;
>  
>    postFixup = ''
> -    moveToOutput lib/libnccl_static.a $dev
> +    moveToOutput lib/libnccl_static.a "$static"
>    '';

Not using `outputStatic` (since it doesn't exist); should be conditioned on presence of `static` output.
