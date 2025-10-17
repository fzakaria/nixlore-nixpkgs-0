From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Fri, 17 Oct 2025 10:42:58 +0000
Message-ID: <452197.rc2439281973@nixpkgs.nixlore.dev>
In-Reply-To: <452197.rc2436620372@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev> <452197.rc2436620372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#discussion_r2439281973
X-GitHub-Login: teutat3s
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

https://peter.sh/experiments/chromium-command-line-switches/

I could not find any fixed bug for window decorations, I would not remove it yet. Here's the PR that introduced the flag for reference: https://github.com/NixOS/nixpkgs/pull/192659.
https://issues.chromium.org/issues/349089078

Regarding IME, I believe that flag is still useful, PRs that introduced it for reference: https://github.com/NixOS/nixpkgs/pull/358620 https://github.com/NixOS/nixpkgs/pull/361341

I'd only agree to remove them IF we can find a source that explains why these flags should no longer be needed. It's still one less flag though :smile:
