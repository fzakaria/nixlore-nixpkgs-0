From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Sat, 16 Aug 2025 07:59:31 +0000
Message-ID: <433455.rc2280308150@nixpkgs.nixlore.dev>
In-Reply-To: <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev> <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#discussion_r2280308150
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -53,17 +53,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        makeWrapper $out/opt/010editor $out/bin/010editor \
> -          --unset QT_PLUGIN_PATH
> -
> -        # Copy the icon and generated desktop file
> -        install -D $out/opt/010_icon_128x128.png $out/share/icons/hicolor/128x128/apps/010.png
> -        install -D $desktopItem/share/applications/* -t $out/share/applications/
> +        mkdir -p $out/bin
> +        cat > $out/bin/010editor <<EOF

I personally prefer wrapping the executable over this, especially since there is no real reason why we should do this. Please revert the changes back.
