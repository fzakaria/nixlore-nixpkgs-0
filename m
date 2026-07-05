From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 21:15:53 +0000
Message-ID: <533961.rc3525644504@nixpkgs.nixlore.dev>
In-Reply-To: <533961.rc3525622112@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev> <533961.rc3525622112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#discussion_r3525644504
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
> @@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      # stripped down version of https://codeberg.org/gentoo/gentoo/src/branch/master/sci-electronics/qelectrotech/files/qelectrotech-0.90_pre20250820-cmake.patch
>      ./system-pugixml.patch
> +    # Qt-only replacements for upstream's KF5 color widgets.
> +    ./qt-color-widgets.patch

Thanks, I checked this. In principle I agree, but in this case the upstream PR was merged after 0.100 on current upstream master, and the upstream patch does not apply cleanly to the 0.100 release source used here.

Using it directly would turn this into a larger adapted backport, so I kept the small 0.100-compatible patch for this interim nixpkgs fix until a QElectroTech release includes the upstream work.
