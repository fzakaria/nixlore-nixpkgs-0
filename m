From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vista-fonts: Strip bitmaps out of Calibri and Cambria fonts
Date: Sat, 09 Aug 2025 12:58:09 +0000
Message-ID: <431335.rc2264699919@nixpkgs.nixlore.dev>
In-Reply-To: <431335.patch.4ba01f711e87@nixpkgs.nixlore.dev>
References: <431335@nixpkgs.nixlore.dev> <431335.patch.4ba01f711e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431335#discussion_r2264699919
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vista-fonts/package.nix b/pkgs/by-name/vi/vista-fonts/package.nix
> @@ -30,10 +34,32 @@ stdenvNoCC.mkDerivation {
>      runHook preInstall
>  
>      mkdir -p $out/share/fonts/truetype
> -    cp *.ttf *.ttc $out/share/fonts/truetype
>  
> -    # Set up no-op font configs to override any aliases set up by
> -    # other packages.
> +    fontforge -c "

Please add a comment as to why we're stripping the bitmaps.
