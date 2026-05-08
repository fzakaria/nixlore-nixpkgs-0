From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: fix desktop icon path
Date: Fri, 08 May 2026 22:13:52 +0000
Message-ID: <515492.rc3211636904@nixpkgs.nixlore.dev>
In-Reply-To: <515492.patch.81694e29b628@nixpkgs.nixlore.dev>
References: <515492@nixpkgs.nixlore.dev> <515492.patch.81694e29b628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515492#discussion_r3211636904
X-GitHub-Login: pbsds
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

Please don't put absolute store paths in `Exec` and `Icon` in [xdg desktop entries](https://specifications.freedesktop.org/desktop-entry-spec/latest/). Desktop environments like GNOME tend to _copy_ such files to `~/.config/autostart` when they are marked for automatic startup. Since these copies don't get their own gcroot their store path references will go inevitably go stale. Please use the basename of executables (assuming its available in `$out/bin/` and `$PATH`) and icons (`$out/share/{pixmap,icons}`) instead.
