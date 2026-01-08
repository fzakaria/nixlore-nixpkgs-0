From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: 0.100 -> 0.101
Date: Thu, 08 Jan 2026 21:20:57 +0000
Message-ID: <469560.rc2673944821@nixpkgs.nixlore.dev>
In-Reply-To: <469560.patch.a6cddcfe93f4@nixpkgs.nixlore.dev>
References: <469560@nixpkgs.nixlore.dev> <469560.patch.a6cddcfe93f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469560#discussion_r2673944821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
> @@ -87,60 +94,95 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        unset GDK_PIXBUF_MODULE_FILE
> +        # Defined in gdk-pixbuf setup hook
> +        findGdkPixbufLoaders "${librsvg}"
> +        makeWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
> +      ''
> +      + optionalString (versionAtLeast finalAttrs.version "0.101") ''
> +        mkdir -p $out/share/applications $out/share/icons/hicolor/scalable/apps
> +        cp -r ${desktopItem}/share/applications $out/share

We have copyDesktopItems for that
