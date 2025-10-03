From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:43:31 +0000
Message-ID: <437723.rc2402992669@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402992669
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
> @@ -0,0 +1,105 @@
> [...]
> +    moveToOutput 'ncu' "''${!outputBin}/bin"
> +    moveToOutput 'ncu-ui' "''${!outputBin}/bin"
> +    moveToOutput 'host/${archDir}' "''${!outputBin}/bin"
> +    moveToOutput 'target/${archDir}' "''${!outputBin}/bin"
> +    wrapQtApp "''${!outputBin}/bin/host/${archDir}/ncu-ui.bin"
> +  ''
> +  # NOTE(@connorbaker): No idea what this platform is or how to patchelf for it.
> +  + lib.optionalString (flags.isJetsonBuild && cudaOlder "12.9") ''

Add note about how 12.8 gets both applied
