From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: add patch jar to fix terracotta
Date: Wed, 26 Nov 2025 15:24:57 +0000
Message-ID: <465171.rc2565437636@nixpkgs.nixlore.dev>
In-Reply-To: <465171.patch.0e3b99e22e73@nixpkgs.nixlore.dev>
References: <465171@nixpkgs.nixlore.dev> <465171.patch.0e3b99e22e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465171#discussion_r2565437636
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -62,65 +128,69 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        size=$n"x"$n
>        mkdir -p $out/share/icons/hicolor/$size/apps
>        magick ${finalAttrs.icon} -resize $size $out/share/icons/hicolor/$size/apps/hmcl.png
>      done
> -
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install -Dm444 HMCL/src/main/resources/assets/img/icon-mac.png $out/share/icons/hicolor/512x512/apps/hmcl.png

We're using a jar file as `src`, not the raw source code, so we don't have this file.
