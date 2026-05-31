From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-cutlass-dsl-libs-base: fix installation for proper discoverability
Date: Sun, 31 May 2026 19:37:51 +0000
Message-ID: <524544.rc3330822880@nixpkgs.nixlore.dev>
In-Reply-To: <524544.rc3307144178@nixpkgs.nixlore.dev>
References: <524544@nixpkgs.nixlore.dev> <524544.rc3307144178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524544#discussion_r3330822880
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
> @@ -27,9 +27,7 @@ buildPythonPackage (finalAttrs: {
>      nvidia-cutlass-dsl-libs-base
>    ];
>  
> -  # The `cutlass` module is provided by `nvidia-cutlass-dsl-libs-base` via a `.pth` file.
> -  # pythonImportsCheck uses PYTHONPATH, which Python's site.py doesn't scan for `.pth` files.
> -  dontUsePythonImportsCheck = true;
> +  pythonImportsCheck = [ "cutlass" ];

Technically yes, but both packages are exposing the same module name. I agree, this choice of packaging by NVIDIA is very weird (unless I'm missing something).
