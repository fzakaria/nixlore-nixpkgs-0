From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule-gui: fix build with cmake4
Date: Sat, 18 Oct 2025 02:34:26 +0000
Message-ID: <453039.rc2441532893@nixpkgs.nixlore.dev>
In-Reply-To: <453039.patch.000b7bd881b3@nixpkgs.nixlore.dev>
References: <453039@nixpkgs.nixlore.dev> <453039.patch.000b7bd881b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453039#discussion_r2441532893
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
> @@ -79,6 +79,9 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      echo "find_package(Threads)" >> cmake/options.cmake
> +
> +    substituteInPlace src/libs/ec/abstracts/CMakeLists.txt \
> +      --replace-fail "CMAKE_MINIMUM_REQUIRED (VERSION 2.8)" "CMAKE_MINIMUM_REQUIRED (VERSION 3.10)"

Is there an upstream PR for this change?
