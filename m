From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] _7zz: make array-bounds non-fatal for gcc 16
Date: Thu, 13 Aug 2026 16:36:08 +0000
Message-ID: <551961.rc3777258335@nixpkgs.nixlore.dev>
In-Reply-To: <551961.rc3769512630@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev> <551961.rc3769512630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961#discussion_r3777258335
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
> @@ -71,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    env.NIX_CFLAGS_COMPILE = toString (
> -    lib.optionals stdenv.hostPlatform.isDarwin [
> +    [
> +      # GCC 16 fails due to what is ostensibly an out-of-bounds read, but it is
> +      # introduced by GCC's own optimizations; building with -O0 or -fno-inline
> +      # does not trigger a failure. Possibly related GCC bug:
> +      # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197
> +      "-Wno-error=array-bounds"

> Maybe we need to keep our eyes peeled for a new issue or report one?

possibly. i'll try to find some time to trawl through bugzilla a bit; it's somewhat confusing to find things but it's possible something's already there and i just missed it.

> Worst case I don't think `-fno-inline` would introduce bugs/vulns, just run a bit slower? 🤔

yeah. it's possible some other flag would do the same too; it's just a method i know of off the top of my head to inhibit a lot of optimizations (which can cause significant slowdowns, but better than full `-O0`) since function inlining is fairly critical for compilers to be able to effectively do cross-function optimization. and inhibiting optimizations in this way is less likely to produce whatever passes gcc is doing to cause this warning.
