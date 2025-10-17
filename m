From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Fri, 17 Oct 2025 15:25:00 +0000
Message-ID: <452197.rc2440380746@nixpkgs.nixlore.dev>
In-Reply-To: <452197.rc2436620372@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev> <452197.rc2436620372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#discussion_r2440380746
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -218,12 +218,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -    # TODO: Remove --ozone-platform=wayland after next electron update,
> -    # see https://github.com/electron/electron/pull/48309
>      makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
>        --add-flags "$out/share/signal-desktop/app.asar" \
>        --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
> -      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \

Okay, let's leave it then.
