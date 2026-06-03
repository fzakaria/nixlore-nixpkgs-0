From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libre-caslon: use installFonts
Date: Wed, 03 Jun 2026 23:04:55 +0000
Message-ID: <513799.rc3352425876@nixpkgs.nixlore.dev>
In-Reply-To: <513799.rc3352403939@nixpkgs.nixlore.dev>
References: <513799@nixpkgs.nixlore.dev> <513799.rc3352403939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513799#discussion_r3352425876
X-GitHub-Login: Sigmanificient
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

I followed what the derivation was previously doing, but actually it true that it is a bit weird 🤔
