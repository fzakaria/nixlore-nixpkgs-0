From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draco: move to by-name, minimize
Date: Fri, 12 Sep 2025 14:18:59 +0000
Message-ID: <440070.rc2344405040@nixpkgs.nixlore.dev>
In-Reply-To: <440070.patch.4f5c50df5581@nixpkgs.nixlore.dev>
References: <440070@nixpkgs.nixlore.dev> <440070.patch.4f5c50df5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440070#discussion_r2344405040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draco/package.nix b/pkgs/by-name/dr/draco/package.nix
> @@ -21,25 +21,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    hash = "sha256-Y1bwBFe3bCklZN2+TBs6mhqDKQjrezMiT5zXlPFuMew=";
>    };
>  
>    # ld: unknown option: --start-group
> -  postPatch = ''
> +  postPatch = lib.optional stdenv.hostPlatform.isDarwin ''
>      substituteInPlace cmake/draco_targets.cmake \
>        --replace "^Clang" "^AppleClang"

As part of the modernize commit, you probably want to replace `--replace` with `--replace-fail` here.
