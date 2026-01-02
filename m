From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: fix GCC 15 build on MinGW
Date: Fri, 02 Jan 2026 18:48:14 +0000
Message-ID: <476274.rc2658232497@nixpkgs.nixlore.dev>
In-Reply-To: <476274.patch.9e8b19355e93@nixpkgs.nixlore.dev>
References: <476274@nixpkgs.nixlore.dev> <476274.patch.9e8b19355e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476274#discussion_r2658232497
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
> @@ -45,15 +45,25 @@ let
> [...]
> -        null; # won't find locale_t on darwin
> +      lib.optionalString
> +        (
> +          (stdenv.hostPlatform.libc == "glibc" || stdenv.hostPlatform.libc == "musl")
> +          && lib.versionOlder version "62.1"
> +        )
> +        ''
> +          # https://sourceware.org/glibc/wiki/Release/2.26#Removal_of_.27xlocale.h.27

Maybe this comment should also be outside the hash-affecting code string?
