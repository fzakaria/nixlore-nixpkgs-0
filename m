From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbill: move icon to spec-compliant location
Date: Fri, 27 Feb 2026 14:03:01 +0000
Message-ID: <494655.rc2864489400@nixpkgs.nixlore.dev>
In-Reply-To: <494655.patch.5c843161c213@nixpkgs.nixlore.dev>
References: <494655@nixpkgs.nixlore.dev> <494655.patch.5c843161c213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494655#discussion_r2864489400
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
> @@ -65,7 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>    makeFlags = "-B";
>  
>    postInstall = ''
> -    install -Dm644 pixmaps/icon.xpm $out/share/pixmaps/xbill.xpm
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    magick pixmaps/icon.xpm -resize 48x48 $out/share/hicolor/48x48/apps/xbill.png

```suggestion
    magick pixmaps/icon.xpm -resize 48x48 $out/share/icons/hicolor/48x48/apps/xbill.png
```
