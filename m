From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch-tokenizers: 1.2.0 -> 1.3.0
Date: Mon, 01 Jun 2026 08:46:21 +0000
Message-ID: <526467.rc3332816112@nixpkgs.nixlore.dev>
In-Reply-To: <526467.patch.f14c7c2af936@nixpkgs.nixlore.dev>
References: <526467@nixpkgs.nixlore.dev> <526467.patch.f14c7c2af936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526467#discussion_r3332816112
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-tokenizers/default.nix b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
> @@ -62,6 +63,10 @@ buildPythonPackage (finalAttrs: {
>    ];
>    dontUseCmakeConfigure = true;
>  
> +  preBuild = ''
> +    export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
> +  '';

Nitpick:

```suggestion
  # pkgs/by-name/cm/cmake/setup-hook.sh
  preBuild = ''
    if ! [[ -v enableParallelBuilding ]]; then
        enableParallelBuilding=1
        echo "cmake: enabled parallel building"
    fi
    if [[ "$enableParallelBuilding" -ne 0 ]]; then
        export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
    fi
  '';
```
