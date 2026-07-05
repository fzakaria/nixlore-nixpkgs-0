From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 21:33:47 +0000
Message-ID: <533961.rc3525666346@nixpkgs.nixlore.dev>
In-Reply-To: <533961.rc3525622112@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev> <533961.rc3525622112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#discussion_r3525666346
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

Done, thanks. I added a short comment next to the local patch, pointing to the upstream PR and clarifying that this is the 0.100-compatible manual backport of the Qt-only color widget fallback.
