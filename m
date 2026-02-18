From: "NicoWeio" <NicoWeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: fix runtime smartctl lookup
Date: Wed, 18 Feb 2026 21:03:49 +0000
Message-ID: <491101.rc2824451514@nixpkgs.nixlore.dev>
In-Reply-To: <491101.rc2824184564@nixpkgs.nixlore.dev>
References: <491101@nixpkgs.nixlore.dev> <491101.rc2824184564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491101#discussion_r2824451514
X-GitHub-Login: NicoWeio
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

I haven't found conclusive guidelines about this either. Guess it's good enough™ like that.
