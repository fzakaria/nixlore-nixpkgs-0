From: "GalladeGuy" <GalladeGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: 2.8.2 -> 2.8.3
Date: Tue, 26 May 2026 16:07:54 +0000
Message-ID: <514440.rc3305172824@nixpkgs.nixlore.dev>
In-Reply-To: <514440.rc3304456944@nixpkgs.nixlore.dev>
References: <514440@nixpkgs.nixlore.dev> <514440.rc3304456944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514440#discussion_r3305172824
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

FLASH_ATTN_CUDA_ARCHS uses a slightly different format than TORCH_CUDA_ARCH_LIST. It takes a semicolon-separated list of integers for the capabilities rather than decimals (e.g. "100;120" instead of "10.0;12.0"), and annoyingly will silently ignore anything in the wrong format, so giving the same string to both lists won't work. See [here](https://github.com/Dao-AILab/flash-attention/blob/6c4f74fb338e0c3cdb07ac6f5eab5f54fc367c15/setup.py#L101). I should have specified that, sorry.
