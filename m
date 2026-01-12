From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Mon, 12 Jan 2026 15:34:40 +0000
Message-ID: <437318.rc2682799950@nixpkgs.nixlore.dev>
In-Reply-To: <437318.patch.372dbae6e415@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev> <437318.patch.372dbae6e415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#discussion_r2682799950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -65,27 +66,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      magick scribbleres/write_512.png -resize ''${i}x''${i} $out/share/icons/hicolor/''${i}x''${i}/apps/styluslabs-write.png
> +    for width in 16 32 64 128 256 512; do
> +      mkdir -p $out/share/icons/hicolor/''${width}x$width/apps
> +      magick scribbleres/write_512.png -resize ''${width}x$width $out/share/icons/hicolor/''${width}x$width/apps/styluslabs-write.png
>      done
>  
> -    install -Dm444 scribbleres/linux/Write.desktop -t $out/share/applications
> +    install -Dm644 scribbleres/linux/Write.desktop -t $out/share/applications

note: this will probably end up as 666 in the nix store anyhow because nix cannot differentiate between user, groups and other permissions.
