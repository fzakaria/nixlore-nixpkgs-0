From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_110: fix build with cmake 4
Date: Wed, 22 Oct 2025 19:39:47 +0000
Message-ID: <453885.rc2453167553@nixpkgs.nixlore.dev>
In-Reply-To: <453885.rc2453141051@nixpkgs.nixlore.dev>
References: <453885@nixpkgs.nixlore.dev> <453885.rc2453141051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453885#discussion_r2453167553
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -60,6 +60,10 @@ stdenv.mkDerivation rec {
>      substituteInPlace deps/curl.mk \
>        --replace-fail 'cd $(dir $<) && $(TAR) jxf $(notdir $<)' \
>                       'cd $(dir $<) && $(TAR) jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
> +  ''
> +  + lib.optionalString (lib.versionOlder version "1.12") ''

Julia 1.12 currently does not need the patch, as all of its dependencies have CMake 3.5 compatibility (see https://github.com/JuliaLang/julia/issues/58186#issuecomment-2825467604).
