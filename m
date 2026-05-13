From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: move icon to spec-compliant location
Date: Wed, 13 May 2026 06:46:54 +0000
Message-ID: <519549.rc3232072633@nixpkgs.nixlore.dev>
In-Reply-To: <519549.patch.6081142f96ef@nixpkgs.nixlore.dev>
References: <519549@nixpkgs.nixlore.dev> <519549.patch.6081142f96ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519549#discussion_r3232072633
X-GitHub-Login: antoineco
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

_Note to reviewers_

I remained conservative in my approach here and simply relocated the existing PNG (512x512 size).
However I would suggest we also generate *other sizes* for that icon, as is done in [several other packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2Ffor+size+in.*%3B+do.*%2F+%2Fmagick.*resize%2F&type=code).

Ref. [Icon Theme Specification, § Icon Lookup](https://specifications.freedesktop.org/icon-theme/latest/#icon_lookup) (freedesktop.org)
