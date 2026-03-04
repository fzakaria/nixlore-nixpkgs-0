From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 08:22:01 +0000
Message-ID: <496462.rc2882438991@nixpkgs.nixlore.dev>
In-Reply-To: <496462.patch.e52c5b2b6ffe@nixpkgs.nixlore.dev>
References: <496462@nixpkgs.nixlore.dev> <496462.patch.e52c5b2b6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496462#discussion_r2882438991
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -67,10 +69,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    postInstall = ''
> -    mkdir -p "$out/share/applications"
> -    cp ./assets/Pineflash.desktop "$out/share/applications/Pineflash.desktop"
> -    mkdir -p "$out/share/pixmaps"
> -    cp ./assets/pine64logo.png "$out/share/pixmaps/pine64logo.png"
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    install -D ./assets/Pineflash.desktop -t $out/share/applications
> +    magick ./assets/pine64logo.png -resize 128x128 $out/share/icons/hicolor/128x128/apps"

```suggestion
    magick ./assets/pine64logo.png -resize 128x128 $out/share/icons/hicolor/128x128/apps/pine64logo.png
```
