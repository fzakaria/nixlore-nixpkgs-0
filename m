From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 19 Nov 2025 16:06:24 +0000
Message-ID: <461699.rc2542665747@nixpkgs.nixlore.dev>
In-Reply-To: <461699.rc2540202932@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.rc2540202932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2542665747
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12938,11 +12938,7 @@ with pkgs;
> [...]
>    };
>  
> -  cataclysmDDA = callPackage ../games/cataclysm-dda { };
> -
> -  cataclysm-dda = cataclysmDDA.stable.tiles;
> -
> -  cataclysm-dda-git = cataclysmDDA.git.tiles;
> +  cataclysmPackages = recurseIntoAttrs (callPackage ../games/cataclysm-dda { });

No thanks.
