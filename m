From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Tue, 07 Jul 2026 19:11:48 +0000
Message-ID: <537158.rc3539029386@nixpkgs.nixlore.dev>
In-Reply-To: <537158.rc3536551719@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev> <537158.rc3536551719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#discussion_r3539029386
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

#371092 pointed this out… I’m trying to get #537028 reviewed first if possible
