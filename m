From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: add support for `cudaPackages.nccl-ep`
Date: Sun, 09 Aug 2026 10:19:23 +0000
Message-ID: <550732.rc3743437764@nixpkgs.nixlore.dev>
In-Reply-To: <550732.rc3743433850@nixpkgs.nixlore.dev>
References: <550732@nixpkgs.nixlore.dev> <550732.rc3743433850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550732#discussion_r3743437764
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
> @@ -50,16 +54,36 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  postFixup = ''
> +    export LD_LIBRARY_PATH="${lib.getLib cudaPackages.cuda_cudart}/lib/stubs''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
> +  '';
> +
>    env = {
>      # `${sourceRoot}/setup.py` insists on reading only from $CUDA_HOME/include
>      CUDA_HOME = (lib.getInclude cudaPackages.cuda_cudart).outPath;
> +    NIX_CLFAGS_COMPILE = "-DCYTHON_COMPRESS_STRINGS=0";

Addressed this in the current force push :)
