From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Tue, 09 Jun 2026 16:11:32 +0000
Message-ID: <508042.rc3382151090@nixpkgs.nixlore.dev>
In-Reply-To: <508042.rc3380397846@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev> <508042.rc3380397846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#discussion_r3382151090
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modelio/package.nix b/pkgs/by-name/mo/modelio/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    cp usr/share/applications/modelio-open-source5.4.desktop $out/share/applications/modelio.desktop
> +    substituteInPlace $out/share/applications/modelio.desktop \
> +      --replace-fail "Exec=/usr/bin/modelio-open-source5.4" "Exec=$out/bin/modelio" \
> +      --replace-fail "Icon=modelio-open-source5.4" "Icon=modelio"
> +
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp usr/share/icons/hicolor/scalable/apps/modelio-open-source5.4.svg \
> +       $out/share/icons/hicolor/scalable/apps/modelio.svg

I added and force pushed:
```
    for size in 16 32 48 64 128 256 512; do
      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
      magick -background none $out/share/icons/hicolor/scalable/apps/modelio.svg -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/modelio.png
    done
```
