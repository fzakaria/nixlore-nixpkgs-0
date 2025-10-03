From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:43:38 +0000
Message-ID: <437723.rc2402993264@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402993264
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
> @@ -0,0 +1,105 @@
> [...]
> +  + lib.optionalString (flags.isJetsonBuild && cudaAtLeast "12.8") ''
> +    nixLog "Removing QNX 800 target directory for Jetson builds"
> +    rm -rfv "''${!outputBin}/target/qnx-800-tegra-a64"
> +  '';
> +
> +  # lib needs libtiff.so.5, but nixpkgs provides libtiff.so.6
> +  preFixup = ''
> +    patchelf --replace-needed libtiff.so.5 libtiff.so "''${!outputBin}/bin/host/${archDir}/Plugins/imageformats/libqtiff.so"

Add nixLog
