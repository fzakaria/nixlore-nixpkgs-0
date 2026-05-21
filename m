From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Thu, 21 May 2026 17:38:13 +0000
Message-ID: <522724.rc3283177960@nixpkgs.nixlore.dev>
In-Reply-To: <522724.rc3283058929@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev> <522724.rc3283058929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#discussion_r3283177960
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -49,15 +50,18 @@ stdenvNoCC.mkDerivation {
> [...]
> +    cp -r --no-preserve=mode "${appimageContents}/resources" "$out/opt/chatzone-desktop/"
>  
> -    mkdir -p $out/share/chatzone-desktop/
> -    cp ${appimageContents}/app_icon.png $out/share/chatzone-desktop/
> -    cp -r ${appimageContents}/usr/share/icons $out/share
> +    mkdir -p "$out/share/chatzone-desktop"
> +    cp "${appimageContents}/app_icon.png" "$out/share/chatzone-desktop/"
> +    cp -r "${appimageContents}/usr/share/icons" "$out/share"

Fixed

The structure is now the following for the package:

```bash
$ fd . result/share/
result/share/applications/
result/share/applications/chatzone.desktop
result/share/hicolor/
result/share/hicolor/128x128/
result/share/hicolor/128x128/apps/
result/share/hicolor/128x128/apps/chatzone-desktop.png
result/share/hicolor/16x16/
result/share/hicolor/16x16/apps/
result/share/hicolor/16x16/apps/chatzone-desktop.png
result/share/hicolor/256x256/
result/share/hicolor/256x256/apps/
result/share/hicolor/256x256/apps/chatzone-desktop.png
result/share/hicolor/32x32/
result/share/hicolor/32x32/apps/
result/share/hicolor/32x32/apps/chatzone-desktop.png
result/share/hicolor/48x48/
result/share/hicolor/48x48/apps/
result/share/hicolor/48x48/apps/chatzone-desktop.png
result/share/hicolor/64x64/
result/share/hicolor/64x64/apps/
result/share/hicolor/64x64/apps/chatzone-desktop.png
```
