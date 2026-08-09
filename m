From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: add support for `cudaPackages.nccl-ep`
Date: Sun, 09 Aug 2026 10:41:12 +0000
Message-ID: <550732.rc3743495927@nixpkgs.nixlore.dev>
In-Reply-To: <550732.rc3743435420@nixpkgs.nixlore.dev>
References: <550732@nixpkgs.nixlore.dev> <550732.rc3743435420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550732#discussion_r3743495927
X-GitHub-Login: thefossguy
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

Sorry about that. I was experimenting. The code now is more acceptable in nixpkgs.
