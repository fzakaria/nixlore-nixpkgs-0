From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: add support for `cudaPackages.nccl-ep`
Date: Sun, 09 Aug 2026 10:18:21 +0000
Message-ID: <550732.rc3743435420@nixpkgs.nixlore.dev>
In-Reply-To: <550732.patch.ded227d63bf9@nixpkgs.nixlore.dev>
References: <550732@nixpkgs.nixlore.dev> <550732.patch.ded227d63bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550732#discussion_r3743435420
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
> @@ -50,16 +54,36 @@ buildPythonPackage (finalAttrs: {
> [...]
>      cython
>      setuptools
>    ];
> 
> +  postFixup = ''
> +    export LD_LIBRARY_PATH="${lib.getLib cudaPackages.cuda_cudart}/lib/stubs''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
> +  '';
> +

I'm not sure we want to play with `LD_LIBRARY_PATH` in the sandbox. Why is it necessary?
