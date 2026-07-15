From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Wed, 15 Jul 2026 17:12:42 +0000
Message-ID: <537028.rc3589332603@nixpkgs.nixlore.dev>
In-Reply-To: <537028.patch.f990cb5abf24@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev> <537028.patch.f990cb5abf24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#discussion_r3589332603
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
> @@ -111,9 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  nativeBuildInputs = [
> -    meson
> -    ninja
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +    buildPackages.meson
> +    buildPackages.ninja

It's a bit odd to get them from buildPackages explicitly, in the non-congruent depsBuildBuild.  Why not put them in `nativeBuildInputs`, spliced as normal?  (`buildPackages.stdenv.cc` would stay in `depsBuildBuild` because it's special.)
