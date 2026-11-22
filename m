From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidcraft: init at 0.51.2
Date: Sun, 22 Nov 2026 13:14:27 +0000
Message-ID: <573809.rc4658248746@nixpkgs.nixlore.dev>
In-Reply-To: <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
References: <573809@nixpkgs.nixlore.dev> <573809.patch.ac4c597e2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573809#discussion_r4658248746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      install -Dm644 $src/assets/platforms/linux/io.tangencylabs.solidcraft.desktop \
> +        $out/share/applications/io.tangencylabs.solidcraft.desktop
> +      install -Dm644 $src/assets/platforms/linux/io.tangencylabs.solidcraft.mime.xml \
> +        $out/share/mime/packages/io.tangencylabs.solidcraft.xml
> +      for size in 16 24 32 48 64 128 256 512; do
> +        icon=$out/share/icons/hicolor/''${size}x''${size}/apps/io.tangencylabs.solidcraft.png
> +        mkdir -p "$(dirname "$icon")"
> +        cp $src/assets/icons/app/linux/exports/hicolor/''${size}x''${size}/apps/io.tangencylabs.solidcraft.png "$icon" >/dev/null

```suggestion
      install -Dm644 assets/platforms/linux/io.tangencylabs.solidcraft.mime.xml \
        $out/share/mime/packages/io.tangencylabs.solidcraft.xml
      for size in 16 24 32 48 64 128 256 512; do
        icon=$out/share/icons/hicolor/''${size}x''${size}/apps/io.tangencylabs.solidcraft.png
        mkdir -p "$(dirname "$icon")"
        cp assets/icons/app/linux/exports/hicolor/''${size}x''${size}/apps/io.tangencylabs.solidcraft.png "$icon" >/dev/null
```
we do not want to ignore changes done in previous phases
