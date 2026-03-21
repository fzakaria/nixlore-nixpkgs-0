From: "dumbmoron" <dumbmoron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Sat, 21 Mar 2026 19:07:15 +0000
Message-ID: <498572.rc2970003797@nixpkgs.nixlore.dev>
In-Reply-To: <498572.rc2966889136@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev> <498572.rc2966889136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#discussion_r2970003797
X-GitHub-Login: dumbmoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -153,16 +155,17 @@ stdenv.mkDerivation {
> [...]
>      in
>      ''
>        mkdir -p "$out/bin"
>  
> -      makeWrapper "${browserBinary}" "$out/bin/chromium" \
> +      makeWrapper "${browserBinary}" "$out/bin/${browserName}" \
>          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
> +        --add-flags "--user-data-dir=\''${CHROME_USER_DATA_DIR:-\''${CHROME_CONFIG_HOME:-\''${XDG_CONFIG_HOME:-\''${HOME}/.config}}/${browserName}}" \

for helium, the conventional location for user data is `~/.config/net.imput.helium`, not `~/.config/helium` - not sure if that is expected to be preserved here
