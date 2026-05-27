From: "Darks1de42" <Darks1de42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: fix wrong icu error
Date: Wed, 27 May 2026 19:37:06 +0000
Message-ID: <523175.rc3313387691@nixpkgs.nixlore.dev>
In-Reply-To: <523175.rc3295016771@nixpkgs.nixlore.dev>
References: <523175@nixpkgs.nixlore.dev> <523175.rc3295016771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523175#discussion_r3313387691
X-GitHub-Login: Darks1de42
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

I tried it with: 
```
substituteInPlace Meta/CMake/check_for_dependencies.cmake \
      --replace-fail "ICU 78.2" "ICU 78.3"
```
in post Patch this works. Then I saw that you already made a fix.
`nix-build -A nixosTests.ladybird` executed successfully
