From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Thu, 16 Oct 2025 16:14:58 +0000
Message-ID: <452197.rc2436620372@nixpkgs.nixlore.dev>
In-Reply-To: <452197.patch.cdeec81a567f@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev> <452197.patch.cdeec81a567f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#discussion_r2436620372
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

I think we should try to delete this line entirely. Electron 38 now respects `XDG_SESSION_TYPE` so it looks like they deem wayland support mature without any additional flags. I've tried running Signal without them and didn't notice anything to be broken. We can reintroduce them later if someone notices a regression. What do you think?
```suggestion
```
