From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microdnf: fix build with cmake4
Date: Sat, 08 Nov 2025 08:17:47 +0000
Message-ID: <454581.rc2506404719@nixpkgs.nixlore.dev>
In-Reply-To: <454581.rc2506110035@nixpkgs.nixlore.dev>
References: <454581@nixpkgs.nixlore.dev> <454581.rc2506110035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454581#discussion_r2506404719
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microdnf/package.nix b/pkgs/by-name/mi/microdnf/package.nix
> @@ -41,6 +41,11 @@ stdenv.mkDerivation rec {
>      pcre2.dev
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required (VERSION 2.8.5)" "cmake_minimum_required(VERSION 3.10)"
> +  '';

Thank you! Done
