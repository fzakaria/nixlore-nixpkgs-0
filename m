From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.8.2
Date: Tue, 11 Nov 2025 13:24:56 +0000
Message-ID: <429821.rc2514229110@nixpkgs.nixlore.dev>
In-Reply-To: <429821.rc2298860639@nixpkgs.nixlore.dev>
References: <429821@nixpkgs.nixlore.dev> <429821.rc2298860639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429821#discussion_r2514229110
X-GitHub-Login: flokli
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

This seems to be consistent with other packages like this, no need to block on this.
