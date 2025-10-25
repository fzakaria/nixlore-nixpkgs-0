From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Sat, 25 Oct 2025 01:08:09 +0000
Message-ID: <454770.rc2462318559@nixpkgs.nixlore.dev>
In-Reply-To: <454770.r3379313135@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev> <454770.r3379313135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#discussion_r2462318559
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch b/pkgs/by-name/ja/jart-jsoncpp/double_conversion.patch
> @@ -0,0 +1,41 @@
> [...]
> +-    double-conversion/strtod.cc
> +-)
> +-target_include_directories(double-conversion PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
> ++find_package(double-conversion CONFIG REQUIRED)
> + 
> + # Main JSON library
> +-add_library(json STATIC
> ++add_library(json SHARED

I think you can have neither `STATIC` nor `SHARED`, and then it will just do the default, so as not to break `pkgsStatic`.
