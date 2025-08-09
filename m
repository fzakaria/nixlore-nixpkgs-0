From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vista-fonts: Strip bitmaps out of Calibri and Cambria fonts
Date: Sat, 09 Aug 2025 13:00:18 +0000
Message-ID: <431335.rc2264700373@nixpkgs.nixlore.dev>
In-Reply-To: <431335.patch.4ba01f711e87@nixpkgs.nixlore.dev>
References: <431335@nixpkgs.nixlore.dev> <431335.patch.4ba01f711e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431335#discussion_r2264700373
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vista-fonts/package.nix b/pkgs/by-name/vi/vista-fonts/package.nix
> @@ -30,10 +34,32 @@ stdenvNoCC.mkDerivation {
> [...]
> +        font2 = fontforge.open(f'{path}({fonts[1]})')
> +        removeBitmaps(font1)
> +        removeBitmaps(font2)
> +        font1.generateTtc(f'$out/share/fonts/truetype/{path}', font2, layer=font.activeLayer)
> +      else:
> +        font = fontforge.open(path)
> +        removeBitmaps(font)
> +        font.generate(f'$out/share/fonts/truetype/{path}')

Could this be rewritten in a more generic way? It's likely we'll never need to strip the bitmaps on more fonts, but these hardcoded `font1` and `font2` variables may prove difficult to rewrite later on.
