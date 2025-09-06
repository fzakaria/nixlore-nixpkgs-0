From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Sat, 06 Sep 2025 22:21:03 +0000
Message-ID: <438672.rc2328387278@nixpkgs.nixlore.dev>
In-Reply-To: <438672.r3193935167@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.r3193935167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2328387278
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
> @@ -41,20 +41,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  patches =
> -    [ ]
> -    ++ lib.optionals stdenv.hostPlatform.isMinGW [
> -      ./mingw-boolean.patch
> -    ];
> +  patches = [
> +    # This is needed by freeimage
> +    ./0001-Compile-transupp.c-as-part-of-the-library.patch

FYI @vcunat, OK to revive `libjpeg_turbo` `freeimage` support because `colmap` needs it? (Coming from https://github.com/NixOS/nixpkgs/commit/608422bd4ba434d02278602bc74c46d10bfde2ba)
