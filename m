From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Wed, 27 Aug 2025 19:29:45 +0000
Message-ID: <431973.rc2305116618@nixpkgs.nixlore.dev>
In-Reply-To: <431973.rc2305097571@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev> <431973.rc2305097571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#discussion_r2305116618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -334,20 +348,18 @@ buildPythonPackage rec {
> [...]
>        --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}"
>  
>      # Strangely, this is never set in cmake
>      substituteInPlace cmake/public/LoadHIP.cmake \
> -      --replace "set(ROCM_PATH \$ENV{ROCM_PATH})" \
> +      --replace-fail \
> +        "set(ROCM_PATH \$ENV{ROCM_PATH})" \
>          "set(ROCM_PATH \$ENV{ROCM_PATH})''\nset(ROCM_VERSION ${lib.concatStrings (lib.intersperse "0" (lib.splitVersion rocmPackages.clr.version))})"

Thanks! Fixed.
