From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: modernize, remove `cudatoolkit`
Date: Sat, 15 Aug 2026 23:24:43 +0000
Message-ID: <539759.rc3790492238@nixpkgs.nixlore.dev>
In-Reply-To: <539759.rc3597353584@nixpkgs.nixlore.dev>
References: <539759@nixpkgs.nixlore.dev> <539759.rc3597353584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539759#discussion_r3790492238
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terra/package.nix b/pkgs/by-name/te/terra/package.nix
> @@ -37,30 +39,37 @@ let
> [...]
>      libxml2
>    ]
> -  ++ lib.optionals enableCUDA [ cuda ]
> +  ++ lib.optionals enableCUDA (
> +    with cudaPackages;
> +    [
> +      cuda_nvcc # crt/host_config.h; even though we include this in nativeBuildInputs, it's needed here too
> +      cuda_cudart

WDYM? `cuda_cudart` is in `buildInputs`, not `nativeBuildInputs`.
