From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Fri, 03 Jul 2026 16:20:42 +0000
Message-ID: <528151.rc3520991464@nixpkgs.nixlore.dev>
In-Reply-To: <528151.rc3520056811@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev> <528151.rc3520056811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#discussion_r3520991464
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-configtool/package.nix b/pkgs/by-name/fc/fcitx5-configtool/package.nix
> @@ -47,43 +30,31 @@ stdenv.mkDerivation rec {
> [...]
> -    fcitx5-qt
> -    qtbase
> -    qtsvg
> -    qtwayland
> -    kitemviews
> -    kwidgetsaddons
> +    kdePackages.fcitx5-qt
> +    kdePackages.qtbase

> Why take these from kdePackages? That seems wrong?

Indeed specifically these 2 packages could be taken from `qt6Packages`, but I wanted to make the expression use only a single attribute set as an argument - `kdePackages`. This way if you want to fix a dependency of `fcitx5-configtool` you won't have to override multiple arguments `fcitx5-configtool` gets. However I understand that with your PR (#533069), this should make no difference.
