From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Wed, 15 Jul 2026 18:25:51 +0000
Message-ID: <537028.rc3589803583@nixpkgs.nixlore.dev>
In-Reply-To: <537028.rc3589332603@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev> <537028.rc3589332603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#discussion_r3589803583
X-GitHub-Login: toastal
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

oh I see what you were asking for
