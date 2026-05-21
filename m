From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: migrate from bundled Electron to packaged
Date: Thu, 21 May 2026 17:37:45 +0000
Message-ID: <522724.rc3283175065@nixpkgs.nixlore.dev>
In-Reply-To: <522724.rc3283048806@nixpkgs.nixlore.dev>
References: <522724@nixpkgs.nixlore.dev> <522724.rc3283048806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522724#discussion_r3283175065
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -49,15 +50,18 @@ stdenvNoCC.mkDerivation {
> [...]
> +    cp "${appimageContents}/app_icon.png" "$out/share/chatzone-desktop/"
> +    cp -r "${appimageContents}/usr/share/icons" "$out/share"
>  
> -    wrapProgram $out/bin/chatzone-desktop \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
> +    makeWrapper "${electron}/bin/electron" "$out/bin/chatzone-desktop" \
> +      --add-flags "$out/opt/chatzone-desktop/resources/app.asar" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \

Great, then removed it.

I actually looked at existing packages (namely `uhk-agent`) which seem to provide it despite using packaged electron, but I guess they just weren't changed.
