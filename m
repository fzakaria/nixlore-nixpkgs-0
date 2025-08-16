From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Sat, 16 Aug 2025 07:58:39 +0000
Message-ID: <433455.rc2280307914@nixpkgs.nixlore.dev>
In-Reply-To: <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev> <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#discussion_r2280307914
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -53,17 +53,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        install -D $desktopItem/share/applications/* -t $out/share/applications/
> +        mkdir -p $out/bin
> +        cat > $out/bin/010editor <<EOF
> +        #! /usr/bin/env bash
> +        unset QT_PLUGIN_PATH
> +        if [ "\$XDG_SESSION_TYPE" = "wayland" ]; then
> +          export QT_QPA_PLATFORM=xcb
> +        fi

I don't think that it's necessary to check the session. Wayland needs `xcb` to work and X11 will work fine with it AFAIK.
