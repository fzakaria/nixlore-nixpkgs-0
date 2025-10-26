From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 21:41:54 +0000
Message-ID: <454427.rc2464123377@nixpkgs.nixlore.dev>
In-Reply-To: <454427.rc2463959386@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.rc2463959386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2464123377
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellarium/package.nix b/pkgs/by-name/st/stellarium/package.nix
> @@ -29,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-9uQ6u1+dSszmKG8eY6kSXhqsCPRGw6tulCTCrLByIxc=";
>    };
>  
> +  patches = [
> +    ./01-fix-qxlsx-import-qt610.patch

The fedora patch has a needless whitespace hunk(?), so I suggest to fetchpatch it from archlinux (https://gitlab.archlinux.org/archlinux/packaging/packages/stellarium/-/raw/ab559b6e9349569278f83c2dfc83990e971a8cb2/qt-6.10.patch). The patch isn't big, but fetching instead of making copy pasta is preferable.
