From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Tue, 11 Aug 2026 15:52:12 +0000
Message-ID: <551032.rc3759527576@nixpkgs.nixlore.dev>
In-Reply-To: <551032.patch.7e7ae52dd316@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev> <551032.patch.7e7ae52dd316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#discussion_r3759527576
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
> @@ -92,44 +125,52 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
> [...]
> +    cudaPackages.libcurand # curand.h
> +    cudaPackages.libcusolver # cusolverDn.h
> +    cudaPackages.libcusparse # cusparse.h
> +    cudaPackages.libcusparse_lt # cusparseLt.h
> +    cudaPackages.libcutensor # cutensor.h
> +    cudaPackages.nccl # nccl.h
> +
> +    (lib.getOutput "static" cudaPackages.cuda_cuxxfilt) # libcufilt.a

Any specific reason to not use `with cudaPackages` here?
