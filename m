From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usb-modeswitch: 2.6.0 -> 2.6.2, cleanup
Date: Wed, 31 Dec 2025 14:22:46 +0000
Message-ID: <475484.rc2655471322@nixpkgs.nixlore.dev>
In-Reply-To: <475484.patch.77cb5c3a5fb5@nixpkgs.nixlore.dev>
References: <475484@nixpkgs.nixlore.dev> <475484.patch.77cb5c3a5fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475484#discussion_r2655471322
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usb-modeswitch/package.nix b/pkgs/by-name/us/usb-modeswitch/package.nix
> @@ -11,19 +11,16 @@
> [...]
>    pname = "usb-modeswitch";
> -  version = "2.6.0";
> +  version = "2.6.2";
>  
>    src = fetchurl {
> -    url = "http://www.draisberghof.de/usb_modeswitch/${pname}-${version}.tar.bz2";
> -    sha256 = "18wbbxc5cfsmikba0msdvd5qlaga27b32nhrzicyd9mdddp265f2";
> +    url = "http://www.draisberghof.de/usb_modeswitch/${finalAttrs.pname}-${finalAttrs.version}.tar.bz2";

`finalAttrs.pname` should just be replaced with the string `usb-modeswitch`. If somebody overrides things and sets a new pname, it will no longer be able to fetch the sources.
