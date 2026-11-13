From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: use copyDesktopItems for desktop entry installation
Date: Fri, 13 Nov 2026 22:39:05 +0000
Message-ID: <565437.rc4569472324@nixpkgs.nixlore.dev>
In-Reply-To: <565437.patch.c647e585bebd@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev> <565437.patch.c647e585bebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437#discussion_r4569472324
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
> @@ -5,14 +5,15 @@
> [...]
>  }:
>  let
>    pname = "geogebra";
>    version = "6-0-794-0";
>  
>    srcIcon = geogebra.srcIcon;
> -  desktopItem = geogebra.desktopItem;
> +  desktopItems = geogebra.desktopItems;

Should be

```nix
  inherit (geogebra) srcIcon desktopItems;
```
