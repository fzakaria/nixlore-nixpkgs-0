From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: use installFonts hook
Date: Mon, 09 Nov 2026 13:00:20 +0000
Message-ID: <520425.rc4512985270@nixpkgs.nixlore.dev>
In-Reply-To: <520425.rc4269857408@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev> <520425.rc4269857408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425#discussion_r4512985270
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -85,15 +92,7 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -
> -    mkdir -p $out/share/fonts/truetype $out/share/fonts/woff2
> -    cp build/fonts/*/*.ttf $out/share/fonts/truetype/
> -    cp build/fonts/*/*.woff2 $out/share/fonts/woff2/
> -
> -    runHook postInstall
> -  '';
> +  preInstall = "cd build/fonts";

Actually, you're right. I should actually enable the mason install phase again, but have `cd`'ed into the directory.
