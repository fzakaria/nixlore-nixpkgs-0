From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: no separateDebugInfo for hosts without a platform
Date: Thu, 02 Jul 2026 19:47:03 +0000
Message-ID: <537404.rc3515714216@nixpkgs.nixlore.dev>
In-Reply-To: <537404.patch.a2d164675f10@nixpkgs.nixlore.dev>
References: <537404@nixpkgs.nixlore.dev> <537404.patch.a2d164675f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537404#discussion_r3515714216
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -127,7 +127,8 @@ let
>        ++ lib.optional static "etc";
>        setOutputFlags = false;
>        separateDebugInfo =
> -        !stdenv.hostPlatform.isDarwin
> +        !stdenv.hostPlatform.isNone

a. Why can't we do `!stdenv.hostPlatform.isXtensa`, `!stdenv.hostPlatform.isEsp32` or if it's picolibc issue then `stdenv.targetPlatform.libc != "picolibc"`. But the main question is, does this effect other platforms other than esp32 or xtensa and if it's picolibc specific?? 

b. Does it effect only embedded platforms (including esp32), at that point can't we implement `isEmbeded` to target all embeded platforms.
