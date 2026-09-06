From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.jax: fix cuda support with cuda 13
Date: Sun, 06 Sep 2026 09:55:43 +0000
Message-ID: <560004.rc3943601278@nixpkgs.nixlore.dev>
In-Reply-To: <560004.patch.c3c18a36161b@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev> <560004.patch.c3c18a36161b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004#discussion_r3943601278
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix b/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix
> @@ -71,10 +71,12 @@ buildPythonPackage (finalAttrs: {
> [...]
>    # for more info.
>    postInstall = ''
> -    mkdir -p $out/${python.sitePackages}/jax_plugins/nvidia/cuda_nvcc/bin
> -    ln -s ${lib.getExe' cudaPackages.cuda_nvcc "ptxas"} $out/${python.sitePackages}/jax_plugins/nvidia/cuda_nvcc/bin/ptxas
> -    ln -s ${lib.getExe' cudaPackages.cuda_nvcc "nvlink"} $out/${python.sitePackages}/jax_plugins/nvidia/cuda_nvcc/bin/nvlink
> -    ln -s ${cudaPackages.cuda_nvcc}/nvvm $out/${python.sitePackages}/jax_plugins/nvidia/cuda_nvcc/nvvm
> +    export OUTPATH="$out/${python.sitePackages}/jax_plugins/nvidia/cuda_nvcc/bin"
> +    export BINPATH="$OUTPATH/bin"

outpath is already bin ?
