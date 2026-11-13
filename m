From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib-games: fix build on darwin
Date: Fri, 13 Nov 2026 06:45:18 +0000
Message-ID: <587506.rc4560471479@nixpkgs.nixlore.dev>
In-Reply-To: <587506.rc4560398018@nixpkgs.nixlore.dev>
References: <587506@nixpkgs.nixlore.dev> <587506.rc4560398018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587506#discussion_r4560471479
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raylib-games/package.nix b/pkgs/by-name/ra/raylib-games/package.nix
> @@ -34,7 +34,9 @@ stdenv.mkDerivation {
>    buildPhase = ''
>      runHook preBuild
>      for d in *; do
> -      if [ -f $d/src/Makefile ]; then
> +      # raylife only has a Linux-specific lowercase makefile, which this test also finds on
> +      # case-insensitive filesystems such as macOS's
> +      if [ -f $d/src/Makefile ] && [ $d != raylife ]; then

raylife already is skipped since the system is case sensitive and its makefile is lowercase.

A cleaner alternative would be to actually include raylife for linux, and skip it for darwin (or fix it for darwin, needs small changes to makefile). But that is different from the current package that does not include raylife.
