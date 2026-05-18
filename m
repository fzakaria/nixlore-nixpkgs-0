From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: use installFonts hook
Date: Mon, 18 May 2026 15:46:43 +0000
Message-ID: <520425.rc3260217374@nixpkgs.nixlore.dev>
In-Reply-To: <520425.patch.8a8bd912c562@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev> <520425.patch.8a8bd912c562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425#discussion_r3260217374
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -87,11 +94,6 @@ stdenvNoCC.mkDerivation rec {
> [...]
>      runHook preInstall
> -
> -    mkdir -p $out/share/fonts/truetype $out/share/fonts/woff2
> -    cp build/fonts/*/*.ttf $out/share/fonts/truetype/
> -    cp build/fonts/*/*.woff2 $out/share/fonts/woff2/
> -
>      runHook postInstall
>    '';

1. just drop the phase, there's no makefile in the repo anyway
2. since the repo includes prebuilt fonts as well, consider entering the build directory to install only the ones Nix compiled
```suggestion
  preInstall = "cd build/fonts";
```
