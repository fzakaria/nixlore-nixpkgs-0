From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gt: 0-unstable-2022-05-08 -> 0-unstable-2025-06-26, libusbgx: 0-unstable-2021-10-31 -> 0.3.0
Date: Thu, 23 Oct 2025 15:14:02 +0000
Message-ID: <453965.rc2455552755@nixpkgs.nixlore.dev>
In-Reply-To: <453965.rc2452090699@nixpkgs.nixlore.dev>
References: <453965@nixpkgs.nixlore.dev> <453965.rc2452090699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453965#discussion_r2455552755
X-GitHub-Login: naturallaw777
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

Thank you all for looking into this!
