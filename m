From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: fix runtime smartctl lookup
Date: Wed, 18 Feb 2026 19:56:48 +0000
Message-ID: <491101.rc2824184564@nixpkgs.nixlore.dev>
In-Reply-To: <491101.patch.c21c309f0425@nixpkgs.nixlore.dev>
References: <491101@nixpkgs.nixlore.dev> <491101.patch.c21c309f0425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491101#discussion_r2824184564
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsmartcontrol/package.nix b/pkgs/by-name/gs/gsmartcontrol/package.nix
> @@ -30,21 +34,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    enableParallelBuilding = true;
>  
> -  preFixup = ''
> -    gappsWrapperArgs+=(
> -      --prefix PATH : "${lib.makeBinPath [ smartmontools ]}"
> -    )
> +  postFixup = ''

I'm not sure what phase is most correct for the wrapping to be in tbh, but it works so 🤷
