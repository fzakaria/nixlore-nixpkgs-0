From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: fix wrong icu error
Date: Sun, 24 May 2026 17:23:44 +0000
Message-ID: <523175.rc3295034174@nixpkgs.nixlore.dev>
In-Reply-To: <523175.rc3295016771@nixpkgs.nixlore.dev>
References: <523175@nixpkgs.nixlore.dev> <523175.rc3295016771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523175#discussion_r3295034174
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -58,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      sed -i '/iconutil/d' UI/CMakeLists.txt
>  
> +    grep -qE 'find_package\(ICU 78\.[0-9]+ EXACT REQUIRED COMPONENTS data i18n uc\)' Meta/CMake/check_for_dependencies.cmake
> +    sed -i -E \

I think substituteInPlace would not work for this case because of the wildcard we have, correct me if I'm wrong. Instead I switched to perl because that should work
