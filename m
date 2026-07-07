From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Tue, 07 Jul 2026 12:51:37 +0000
Message-ID: <537158.rc3536551719@nixpkgs.nixlore.dev>
In-Reply-To: <537158@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#discussion_r3536551719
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

This doesn't seem right. buildPackages is pkgsBuildHost.  What's wrong with splicing?
