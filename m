From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenoh-c: fix CMake export, zenoh-cpp: fix CMake export
Date: Fri, 14 Aug 2026 20:56:23 +0000
Message-ID: <552603.rc3787109816@nixpkgs.nixlore.dev>
In-Reply-To: <552603.patch.c58766579d10@nixpkgs.nixlore.dev>
References: <552603@nixpkgs.nixlore.dev> <552603.patch.c58766579d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552603#discussion_r3787109816
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
> @@ -31,18 +31,33 @@ stdenv.mkDerivation rec {
>      "dev"
>    ];
>  
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.isStatic)

This should rather be?
```suggestion
    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
```
(the line has no effect though; it always builds .a and so).
