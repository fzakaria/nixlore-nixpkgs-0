From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge-xt: install desktop files and icons
Date: Mon, 16 Feb 2026 13:21:31 +0000
Message-ID: <490795.rc2812414389@nixpkgs.nixlore.dev>
In-Reply-To: <490795.patch.4a50a2d0242d@nixpkgs.nixlore.dev>
References: <490795@nixpkgs.nixlore.dev> <490795.patch.4a50a2d0242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490795#discussion_r2812414389
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-xt/package.nix b/pkgs/by-name/su/surge-xt/package.nix
> @@ -85,6 +85,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    install -Dm644 -t $out/share/applications \
> +      $src/scripts/installer_linux/assets/applications/Surge-XT.desktop \
> +      $src/scripts/installer_linux/assets/applications/Surge-XT-FX.desktop
> +
> +    substituteInPlace $out/share/applications/Surge-XT.desktop \
> +      --replace-fail '"/usr/bin/Surge XT"' "\"$out/bin/Surge XT\""
> +    substituteInPlace $out/share/applications/Surge-XT-FX.desktop \
> +      --replace-fail '"/usr/bin/Surge XT Effects"' "\"$out/bin/Surge XT Effects\""

Using an absolute path for `Exce` has some issues with desktops like KDE Plasma; see #308324

```suggestion
    substituteInPlace $out/share/applications/Surge-XT.desktop \
      --replace-fail '"/usr/bin/Surge XT"' '"Surge XT"'
    substituteInPlace $out/share/applications/Surge-XT-FX.desktop \
      --replace-fail '"/usr/bin/Surge XT Effects"' '"Surge XT Effects"'
```
