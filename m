From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 20:57:31 +0000
Message-ID: <533961.rc3525622112@nixpkgs.nixlore.dev>
In-Reply-To: <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev> <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#discussion_r3525622112
X-GitHub-Login: doronbehar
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

So in such cases, if there's an upstream PR that fixes this, it is common & good practice to use `fetchpatch` for it, with a link to the upstream PR or commit - this way it is easy to fully verify whether upstream has included it in the next release etc. It also saves space in Nixpkgs' source (which is already pretty big!).
