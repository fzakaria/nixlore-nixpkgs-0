From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 19 Nov 2025 01:58:06 +0000
Message-ID: <461699.rc2540202932@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.42205b8a731b@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.42205b8a731b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2540202932
X-GitHub-Login: DeeUnderscore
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

Sorry, I meant to add `cataclysm-dda` as a top-level, all-packages alias, not a deprecated alias.

```suggestion
  cataclysmPackages = recurseIntoAttrs (callPackage ../games/cataclysm-dda { });
  
  cataclysm-dda = cataclysmPackages.dark-days-ahead.withTiles;
```
