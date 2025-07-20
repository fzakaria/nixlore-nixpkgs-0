From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Sun, 20 Jul 2025 19:36:36 +0000
Message-ID: <426978.rc2217931779@nixpkgs.nixlore.dev>
In-Reply-To: <426978.rc2217921417@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev> <426978.rc2217921417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978#discussion_r2217931779
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
> @@ -31,27 +33,43 @@ let
> [...]
> -      sha256 = "sha256-3yjIGzN+/moP2OVGDIAy4zPqUroSjx3c2mJjdZGhTsY=";
> +      rev = "f83671d17ea67e335b34f8028a7e6d78bca735d7";
> +      sha256 = "sha256-FiZdwzsaMhS+5EYTcVU1LVax2H1FidQw97xZklNH2R4=";
>      };
>  
> -    nativeBuildInputs = [ gtk3 ];
> +    # This gets stuck on fixup for some reason. Please help.
> +    dontFixup = true;

A lockup, described in:
- https://github.com/NixOS/nixpkgs/issues/426952

It would run a `find` command during the fixup phase, which would not find anything; and thus the script would error out, but without showing an error in the end.

Unfortunately, verbose mode, nor `--show-trace` gave me any useful info here.
