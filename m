From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gt: 0-unstable-2022-05-08 -> 0-unstable-2025-06-26, libusbgx: 0-unstable-2021-10-31 -> 0.3.0
Date: Wed, 22 Oct 2025 13:22:57 +0000
Message-ID: <453965.rc2452090699@nixpkgs.nixlore.dev>
In-Reply-To: <453965.patch.43aaed37c2ad@nixpkgs.nixlore.dev>
References: <453965@nixpkgs.nixlore.dev> <453965.patch.43aaed37c2ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453965#discussion_r2452090699
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gt/package.nix b/pkgs/by-name/gt/gt/package.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
>      cmakeFlagsArray+=("-DBASH_COMPLETION_COMPLETIONSDIR=$out/share/bash-completions/completions")
>    '';
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +      'cmake_minimum_required(VERSION 2.8)' \
> +      'cmake_minimum_required(VERSION ${cmake.version})'

Not sure if it's a good idea to reuse the cmake.version here instead of hard-coding a proven version.
