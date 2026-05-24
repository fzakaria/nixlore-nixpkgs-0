From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: fix wrong icu error
Date: Sun, 24 May 2026 08:21:10 +0000
Message-ID: <523175.rc3294120399@nixpkgs.nixlore.dev>
In-Reply-To: <523175.patch.5db64038cbb3@nixpkgs.nixlore.dev>
References: <523175@nixpkgs.nixlore.dev> <523175.patch.5db64038cbb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523175#discussion_r3294120399
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -58,6 +58,11 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      sed -i '/iconutil/d' UI/CMakeLists.txt
>  
> +    grep -qE 'find_package\(ICU [0-9]+\.[0-9]+ EXACT REQUIRED COMPONENTS data i18n uc\)' Meta/CMake/check_for_dependencies.cmake
> +    sed -i -E \
> +      's/find_package\(ICU [0-9]+\.[0-9]+ EXACT REQUIRED COMPONENTS data i18n uc\)/find_package(ICU ${icu78.version} EXACT REQUIRED COMPONENTS data i18n uc)/' \

Let's match on icu 78.y instead of x.y, so we get a better error when it's eventually upgraded to a different major version
