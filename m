From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Mon, 25 Aug 2025 18:52:44 +0000
Message-ID: <429821.rc2298860639@nixpkgs.nixlore.dev>
In-Reply-To: <429821.r3152646022@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev> <429821.r3152646022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#discussion_r2298860639
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attention/default.nix b/pkgs/development/python-modules/flash-attention/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    export CC=${backendStdenv.cc}/bin/cc
> +    export CXX=${backendStdenv.cc}/bin/c++
> +    export CUDA_HOME=${cuda-native-redist}
> +    export FLASH_ATTENTION_SKIP_CUDA_BUILD="FALSE"
> +    export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
> +  '';
> +
> +  preBuild = ''

Doesn’t their build system have logic to arrive at good numbers for this automatically? IIRC there was an issue with NVCC where using the maximum amount of parallelism would require a few hundred GB of RAM to compile the kernels.
