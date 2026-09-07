From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numba-cuda: init at 0.30.4
Date: Mon, 07 Sep 2026 19:10:56 +0000
Message-ID: <560567.rc3952143107@nixpkgs.nixlore.dev>
In-Reply-To: <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev> <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567#discussion_r3952143107
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs (prevAttrs: {
> +    requiredSystemFeatures = [ "cuda" ];
> +
> +    nativeBuildInputs = (prevAttrs.nativeBuildInputs or [ ]) ++ [ cudaPackages.cuda_nvcc ];
> +
> +    # cuda_runtime.h, cuda_fp16.h
> +    buildInputs = (prevAttrs.buildInputs or [ ]) ++ [ cudaPackages.cuda_cudart ];

should these be in the check inputs? or should they just be moved to the non-test packages inputs? not sure...
