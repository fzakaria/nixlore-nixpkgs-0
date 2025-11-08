From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zandronum: add desktop file
Date: Sat, 08 Nov 2025 04:10:37 +0000
Message-ID: <456766.rc2506159234@nixpkgs.nixlore.dev>
In-Reply-To: <456766.rc2483962915@nixpkgs.nixlore.dev>
References: <456766@nixpkgs.nixlore.dev> <456766.rc2483962915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456766#discussion_r2506159234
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

I added a comment to explain why this is done. Sorry for the delay.
