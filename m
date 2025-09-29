From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Mon, 29 Sep 2025 19:40:46 +0000
Message-ID: <438672.rc2389075150@nixpkgs.nixlore.dev>
In-Reply-To: <438672.rc2328387278@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.rc2328387278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2389075150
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

The newer version of the PR no longer needs this change.
