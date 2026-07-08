From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunkit: 1.2.2 -> 1.3.2
Date: Wed, 08 Jul 2026 02:26:21 +0000
Message-ID: <537958.rc3540836716@nixpkgs.nixlore.dev>
In-Reply-To: <537958.patch.c8d9891922cf@nixpkgs.nixlore.dev>
References: <537958@nixpkgs.nixlore.dev> <537958.patch.c8d9891922cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537958#discussion_r3540836716
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -52,15 +52,15 @@ stdenv.mkDerivation (finalAttrs: {
>    dontStrip = true;
>  
>    passthru = {
> -    tests.boot = callPackage ./boot-test.nix {
> -      krunkit = finalAttrs.finalPackage;
> -    };
> +    tests.boot = lib.optional stdenv.isDarwin (

This *could* be a separate commit.
