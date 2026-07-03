From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: no separateDebugInfo for hosts without a platform
Date: Fri, 03 Jul 2026 13:40:37 +0000
Message-ID: <537404.rc3520214281@nixpkgs.nixlore.dev>
In-Reply-To: <537404.rc3515714216@nixpkgs.nixlore.dev>
References: <537404@nixpkgs.nixlore.dev> <537404.rc3515714216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537404#discussion_r3520214281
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

> I noted the is `!= "picolibc"` in the comment. But well, the problem isn’t really any of these per se: it’s that `picolibc` uses Meson which use Python which pulls in a bunch of crap… one of those dependencies ends up being a `openssl` which has a check for the C compiler which collapses all the laziness & ends up in a cycle. A more “correct” solution would be to make a minimal Meson with less dependencies when used as `buildPackages.meson`… or getting upstream picolibc to ditch such a heavy toolchain for a minimal C library (why do we need Python for this?)… or having not having OpenSSL check the C compiler to begin with?

Well if this is specifically effects any system based on "picolibc" then I prefer if you use `stdenv.targetPlatform.libc != "picolibc"` since it's not necessarily platform specific Eg.  `xtensa` or `xtensa-esp` (Esp32) . 

But I think it would be good to merge https://github.com/NixOS/nixpkgs/pull/537028 which solves the meson with less dependencies problem.

> Tangentially does it make sense for embedded systems to want separateDebugInfo at all?

Not sure, I guess it could be adjusted later on if the needs for it exists.

> This isn’t the commit I want to make, but without getting around this, no one can use picolibc as a C lib in nixpkgs.

I am aware, this is not just the only pr https://github.com/NixOS/nixpkgs/pull/537028 there is as well to make it work.

---

To summarize, if it only effects picolibc then make  disable separateDebugInfo if based on picolibc for openssl & considerations for embedded can be at a later when there is a need.
