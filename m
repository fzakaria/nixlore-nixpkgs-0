From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: fetch icon from website, resize using imagemagick, install & add to desktop entry (linux)
Date: Sat, 15 Nov 2025 00:22:03 +0000
Message-ID: <461748.rc2529311204@nixpkgs.nixlore.dev>
In-Reply-To: <461748.patch.99baa239215a@nixpkgs.nixlore.dev>
References: <461748@nixpkgs.nixlore.dev> <461748.patch.99baa239215a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461748#discussion_r2529311204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
> @@ -96,6 +105,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      find $out/share/sunvox/sunvox -type f -name readme.txt -delete
>      rmdir $out/share/sunvox/sunvox/${bindir} $out/share/sunvox/sunvox
> +
> +    # Resize & install icons
> +    for size in 16 24 32 48 64 128 256; do
> +        mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
> +        ${imagemagick}/bin/convert ${icon} -resize ''${size}x''${size} \
> +        $out/share/icons/hicolor/''${size}x''${size}/apps/sunvox.png

```suggestion
        magick ${icon} -resize ''${size}x''${size} $out/share/icons/hicolor/''${size}x''${size}/apps/sunvox.png
```
we want to use it from nativeBuildInputs/PATH
also lets avoid the warning about convert being phased out.
