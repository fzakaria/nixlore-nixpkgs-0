From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvdisaster: 0.79.10 -> 0.79.10-pl5, modernization, added myself as maintainer
Date: Mon, 25 Aug 2025 09:34:49 +0000
Message-ID: <435662.rc2297606829@nixpkgs.nixlore.dev>
In-Reply-To: <435662.patch.dbb6eaff8680@nixpkgs.nixlore.dev>
References: <435662@nixpkgs.nixlore.dev> <435662.patch.dbb6eaff8680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435662#discussion_r2297606829
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvdisaster/package.nix b/pkgs/by-name/dv/dvdisaster/package.nix
> @@ -1,46 +1,49 @@
> [...]
> -  gtk2,
> -  enableSoftening ? true,
> +  gtk3,
> +  wrapGAppsHook3,
> +  withGui ? true,
>  }:
>  
>  stdenv.mkDerivation rec {

Since you're modernising, might as well use `finalAttrs` for ease of downstream overriding.
