From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 19:00:30 +0000
Message-ID: <437723.rc2403049395@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.c6015a146b3b@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.c6015a146b3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2403049395
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3199,13 +3199,19 @@ self: super: with self; {
> [...]
> -    );
> +    cudaPackages =
> +      # CuDNN 9 is not supported:
> +      # https://github.com/cupy/cupy/issues/8215
> +      # NOTE: cupy 14 will drop support for cuDNN entirely.
> +      # https://github.com/cupy/cupy/pull/9326
> +      let
> +        version = if pkgs.cudaPackages.backendStdenv.hasJetsonCudaCapability then "8.9.5" else "8.9.7";

Update for thor
