From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: move icon to spec-compliant location
Date: Wed, 13 May 2026 20:04:15 +0000
Message-ID: <519549.rc3237119593@nixpkgs.nixlore.dev>
In-Reply-To: <519549.rc3232072633@nixpkgs.nixlore.dev>
References: <519549@nixpkgs.nixlore.dev> <519549.rc3232072633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519549#discussion_r3237119593
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
> @@ -151,6 +151,10 @@ stdenv.mkDerivation rec {
>        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
>        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime=true}}"
>  
> +    # Move the icon to a spec-compliant location
> +    mkdir -p $out/share/icons/hicolor/512x512
> +    mv $out/share/{pixmaps,icons/hicolor/512x512/apps}

we *could*, but I'm not sure it's worth a new dependency just for icons, my philosophy with resizing has been to match what upstream provides as closely as possible, and only resize when it's a nonstandard size for hicolor.
