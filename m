From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: create macOS .app bundle
Date: Sat, 29 Aug 2026 22:18:27 +0000
Message-ID: <557789.rc3887825249@nixpkgs.nixlore.dev>
In-Reply-To: <557789.patch.c9c187a82509@nixpkgs.nixlore.dev>
References: <557789@nixpkgs.nixlore.dev> <557789.patch.c9c187a82509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557789#discussion_r3887825249
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -82,22 +83,46 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      geometry="$size"x"$size"
> -      mkdir -p "$out/share/icons/hicolor/$geometry/apps"
> -      magick package/windows.svg -resize "$geometry" \
> -        "$out/share/icons/hicolor/$geometry/apps/pandora_launcher.png"
> -    done
> -  '';
> +  desktopItems = lib.optionals stdenv.hostPlatform.isLinux (
> +    lib.singleton (makeDesktopItem {

`optionals`+`singleton` is the same as just `optional`, or just put `optionals stdenv.hostPlatform.isLinux [ (makeDesktopItem {}) ]`
