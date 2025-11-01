From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zandronum: add desktop file
Date: Sat, 01 Nov 2025 22:39:59 +0000
Message-ID: <456766.rc2483981229@nixpkgs.nixlore.dev>
In-Reply-To: <456766.rc2483962915@nixpkgs.nixlore.dev>
References: <456766@nixpkgs.nixlore.dev> <456766.rc2483962915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456766#discussion_r2483981229
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zandronum/package.nix b/pkgs/by-name/za/zandronum/package.nix
> @@ -104,6 +123,14 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper $out/lib/zandronum/zandronum${suffix} $out/bin/zandronum${suffix}
>      wrapProgram $out/bin/zandronum${suffix} \
>        --set LC_ALL="C"
> +
> +    for size in 16 24 32 48 64 128 256; do
> +      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
> +      magick $src/src/win32/zandronum.ico -background none -resize "$size"x"$size" -flatten \

Upstream does not provide a png or svg file that we can use for the desktop file, they only have a `.ico` which is used for windows. I believe the snippet itself is self explanatory, but I can add a comment to make it clearer.

I opted to use `imagemagick` because `gzdoom` was also missing a png file some time ago, and was fixed with the exact same way in https://github.com/NixOS/nixpkgs/pull/262766.
