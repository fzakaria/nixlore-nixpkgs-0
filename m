From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libre-caslon: use installFonts
Date: Wed, 03 Jun 2026 23:00:19 +0000
Message-ID: <513799.rc3352403939@nixpkgs.nixlore.dev>
In-Reply-To: <513799.patch.2b0b15e10c9e@nixpkgs.nixlore.dev>
References: <513799@nixpkgs.nixlore.dev> <513799.patch.2b0b15e10c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513799#discussion_r3352403939
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-caslon/package.nix b/pkgs/by-name/li/libre-caslon/package.nix
> @@ -13,38 +14,38 @@ stdenv.mkDerivation rec {
> [...]
> -    cp -v "libre-caslon-text-${version}-src/fonts/OTF/"*.otf $out/share/fonts/opentype/
> -    cp -v "libre-caslon-display-${version}-src/fonts/OTF/"*.otf $out/share/fonts/opentype/
> -    cp -v libre-caslon-text-${version}-src/README.md libre-caslon-text-${version}-src/FONTLOG.txt $out/share/doc/${pname}-${version}
> +  nativeBuildInputs = [ installFonts ];
> +
> +  postInstall = ''
> +    install -Dm444 \
> +      libre-caslon-text-${finalAttrs.version}-src/{README.md,FONTLOG.txt} \

why would we install readme & changelog ?
btw, we can set meta.changelog to eg. https://github.com/impallari/Libre-Caslon-Text/blob/master/FONTLOG.txt
