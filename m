From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: no separateDebugInfo for hosts without a platform
Date: Fri, 03 Jul 2026 13:32:37 +0000
Message-ID: <537404.rc3520166687@nixpkgs.nixlore.dev>
In-Reply-To: <537404.rc3515714216@nixpkgs.nixlore.dev>
References: <537404@nixpkgs.nixlore.dev> <537404.rc3515714216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537404#discussion_r3520166687
X-GitHub-Login: toastal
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

I noted the is `!= "picolibc"` in the comment. But well, the problem isn’t really any of these per se: it’s that `picolibc` uses Meson which use Python which pulls in a bunch of crap… one of those dependencies ends up being a `openssl` which has a check for the C compiler which collapses all the laziness & ends up in a cycle. A more “correct” solution would be to make a minimal Meson with less dependencies when used as `buildPackages.meson`… or getting upstream picolibc to ditch such a heavy toolchain for a minimal C library (why do we need Python for this?)… or having not having OpenSSL check the C compiler to begin with?

Tangentially does it make sense for embedded systems to want separateDebugInfo at all?

This isn’t the commit I want to make, but without getting around this, no one can use picolibc as a C lib in nixpkgs.
