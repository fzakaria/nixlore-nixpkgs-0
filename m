From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Thu, 21 May 2026 17:18:06 +0000
Message-ID: <522724.rc3283058929@nixpkgs.nixlore.dev>
In-Reply-To: <522724.patch.4de08acc3d1a@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev> <522724.patch.4de08acc3d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#discussion_r3283058929
X-GitHub-Login: RossSmyth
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

These should go in the standard freedesktop icon dirs with the proper names.
