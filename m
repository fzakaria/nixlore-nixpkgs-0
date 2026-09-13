From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] joplin-desktop: 3.6.16 -> 3.7.18
Date: Sun, 13 Sep 2026 11:28:53 +0000
Message-ID: <562806.rc3999485266@nixpkgs.nixlore.dev>
In-Reply-To: <562806.patch.29d2812b7e28@nixpkgs.nixlore.dev>
References: <562806@nixpkgs.nixlore.dev> <562806.patch.29d2812b7e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562806#discussion_r3999485266
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -100,11 +100,15 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    env = {
>      ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +    ELECTRON_OVERRIDE_DIST_PATH = electron.dist;

This doesn't seem to be necessary, removing it does not fail the build – probably because electronDist is overridden for electron-builder anyway. (at the end of buildPhase)
