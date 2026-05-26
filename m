From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: 2.8.2 -> 2.8.3
Date: Tue, 26 May 2026 17:32:04 +0000
Message-ID: <514440.rc3305672377@nixpkgs.nixlore.dev>
In-Reply-To: <514440.rc3304456944@nixpkgs.nixlore.dev>
References: <514440@nixpkgs.nixlore.dev> <514440.rc3304456944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514440#discussion_r3305672377
X-GitHub-Login: GaetanLepage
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

Nice catch. I did check for the `;`, but not far enough to see the `.` issue. Fixed now.
