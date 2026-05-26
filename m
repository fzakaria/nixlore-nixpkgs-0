From: "GalladeGuy" <GalladeGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: 2.8.2 -> 2.8.3
Date: Tue, 26 May 2026 14:26:51 +0000
Message-ID: <514440.rc3304456944@nixpkgs.nixlore.dev>
In-Reply-To: <514440.patch.f4adbf877daf@nixpkgs.nixlore.dev>
References: <514440@nixpkgs.nixlore.dev> <514440.patch.f4adbf877daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514440#discussion_r3304456944
X-GitHub-Login: GalladeGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -2,74 +2,114 @@
> [...]
> +      export MAX_JOBS="$NIX_BUILD_CORES"
> +      export NVCC_THREADS=2
> +    '';
> +
> +    env = lib.optionalAttrs cudaSupport {
> +      FORCE_BUILD = "TRUE";
> +      FLASH_ATTENTION_SKIP_CUDA_BUILD = "FALSE";
> +      TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" cudaCapabilities}";

You should consider setting FLASH_ATTN_CUDA_ARCHS as well. setup.py sets it to "80;90;100;110;120" by default, which increases compile times and memory usage significantly despite most users only needing support for one or two archs. It's fine if there's a build cache, but in my case I wanted to modify the package and was unable to build it on my machine at the default MAX_JOBS until changing that.
