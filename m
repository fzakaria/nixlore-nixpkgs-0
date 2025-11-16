From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: fetch icon from website, resize using imagemagick, install & add to desktop entry (linux)
Date: Sun, 16 Nov 2025 20:39:32 +0000
Message-ID: <461748.rc2532218669@nixpkgs.nixlore.dev>
In-Reply-To: <461748.patch.99baa239215a@nixpkgs.nixlore.dev>
References: <461748@nixpkgs.nixlore.dev> <461748.patch.99baa239215a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461748#discussion_r2532218669
X-GitHub-Login: OPNA2608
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
> +        magick ${icon} -resize ''${size}x''${size} \
> +        $out/share/icons/hicolor/''${size}x''${size}/apps/sunvox.png

Indentation's abit wack here, but I don't know OTTOMH if we have any written-down requirements for that… I'll prolly just adjust that to my preference on the next bump or smth, no point in blocking on that.
