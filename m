From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webull-desktop: fix un-findable .desktop file
Date: Fri, 10 Apr 2026 21:32:55 +0000
Message-ID: <502014.rc3066844388@nixpkgs.nixlore.dev>
In-Reply-To: <502014.patch.356ee9197f29@nixpkgs.nixlore.dev>
References: <502014@nixpkgs.nixlore.dev> <502014.patch.356ee9197f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502014#discussion_r3066844388
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
> @@ -60,7 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
>      mkdir $out/bin
>      ln -s $out/usr/local/WebullDesktop/WebullDesktop $out/bin/webull-desktop
>      substituteInPlace $out/usr/share/applications/WebullDesktop.desktop \
> -      --replace-fail Categories=Utiltity Categories=Finance
> +      --replace-fail Categories=Utiltity Categories=Finance \
> +      --replace-fail "Exec=/usr/local/WebullDesktop/WebullDesktop" "Exec=$out/bin/webull-desktop" \

Please don't put absolute store paths in `Exec` and `Icon` in [xdg desktop entries](https://specifications.freedesktop.org/desktop-entry-spec/latest/). Desktop environments like GNOME tend to _copy_ such files to `~/.config/autostart` when they are marked for automatic startup. Since these copies don't get their own gcroot their store path references will go inevitably go stale. Please use the basename of executables (assuming its available in `$out/bin/` and `$PATH`) and icons (`$out/share/{pixmap,icons}`) instead.


```suggestion
      --replace-fail "Exec=/usr/local/WebullDesktop/WebullDesktop" "Exec=webull-desktop" \
```
