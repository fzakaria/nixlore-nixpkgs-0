From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: fix desktop icon path
Date: Sun, 31 May 2026 20:00:58 +0000
Message-ID: <515492.rc3330852097@nixpkgs.nixlore.dev>
In-Reply-To: <515492.rc3211636904@nixpkgs.nixlore.dev>
References: <515492@nixpkgs.nixlore.dev> <515492.rc3211636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515492#discussion_r3330852097
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
> @@ -72,7 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ln -sf "$out/opt/ticktick/ticktick" "$out/bin/ticktick"
>  
>      substituteInPlace "$out/share/applications/ticktick.desktop" \
> -      --replace "Exec=/opt/TickTick/ticktick" "Exec=$out/bin/ticktick"
> +      --replace-fail "Exec=/opt/TickTick/ticktick" "Exec=$out/bin/ticktick" \
> +      --replace-fail "Icon=ticktick" "Icon=$out/share/icons/hicolor/256x256/apps/ticktick.png"

please don't put icons in $out/share/pixmaps, it is not spec compliant!

see #428824
