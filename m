From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 19:46:09 +0000
Message-ID: <454427.rc2464053384@nixpkgs.nixlore.dev>
In-Reply-To: <454427.rc2463958780@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.rc2463958780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2464053384
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -42,34 +34,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      indilib
>      libnova
>      exiv2
>      md4c
>      nlopt
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isLinux [
> -    qtwayland

I have added that line back in.

I removed it as the [`qt6.wrapQtAppsHook`](https://github.com/NixOS/nixpkgs/blob/f3d874fb9d2240ecacdfd6e2ce75cd442243a04e/pkgs/development/libraries/qt-6/default.nix#L125-L141) includes `qtWayland`.
