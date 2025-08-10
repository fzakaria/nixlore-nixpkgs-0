From: "astra90x" <astra90x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vista-fonts: Strip bitmaps out of Calibri and Cambria fonts
Date: Sun, 10 Aug 2025 05:17:59 +0000
Message-ID: <431335.rc2265118475@nixpkgs.nixlore.dev>
In-Reply-To: <431335.rc2264700373@nixpkgs.nixlore.dev>
References: <431335@nixpkgs.nixlore.dev> <431335.rc2264700373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431335#discussion_r2265118475
X-GitHub-Login: astra90x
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

I don't think rewriting this later on will be any harder than it is to do it now, but sure, though IMO the code is still rather fragile if it's ever to be used on more fonts.
