From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avogadrolibs: use --replace-fail; fix incorrect replacement
Date: Tue, 14 Apr 2026 07:27:23 +0000
Message-ID: <509790.rc3077788701@nixpkgs.nixlore.dev>
In-Reply-To: <509790.patch.dc47f2d226b0@nixpkgs.nixlore.dev>
References: <509790@nixpkgs.nixlore.dev> <509790.patch.dc47f2d226b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509790#discussion_r3077788701
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avogadrolibs/package.nix b/pkgs/by-name/av/avogadrolibs/package.nix
> @@ -85,10 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
>    # Fix the broken CMake files to use the correct paths
>    postInstall = ''
>      substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsConfig.cmake \
> -      --replace "$out/" ""
> +      --replace-fail "$out/" ""
>  
>      substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsTargets.cmake \
> -      --replace "_IMPORT_PREFIX}/$out" "_IMPORT_PREFIX}/"

The meaning has changed.  If the substitution wasn't correct before please change commit message to reflex it.
