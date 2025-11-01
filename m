From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zandronum: add desktop file
Date: Sat, 01 Nov 2025 21:57:29 +0000
Message-ID: <456766.rc2483962915@nixpkgs.nixlore.dev>
In-Reply-To: <456766.patch.e86da036262b@nixpkgs.nixlore.dev>
References: <456766@nixpkgs.nixlore.dev> <456766.patch.e86da036262b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456766#discussion_r2483962915
X-GitHub-Login: lassulus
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

not 100% happy about zandronum depending on imagemagick now, can we at least get a comment to why it is needed and what the effect is of this? :)
