From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Thu, 21 May 2026 17:58:59 +0000
Message-ID: <522724.rc3283310016@nixpkgs.nixlore.dev>
In-Reply-To: <522724.rc3283068297@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev> <522724.rc3283068297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#discussion_r3283310016
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -49,15 +50,18 @@ stdenvNoCC.mkDerivation {
> [...]
> +    cp -r "${appimageContents}/usr/share/icons" "$out/share"
>  
> -    wrapProgram $out/bin/chatzone-desktop \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +    makeWrapper "${electron}/bin/electron" "$out/bin/chatzone-desktop" \
> +      --add-flags "$out/opt/chatzone-desktop/resources/app.asar" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --set-default ELECTRON_IS_DEV 0

It is good to add `ELECTRON_FORCE_IS_PACKAGED` as that disables some things in Electron itself (logging primarily iirc).
