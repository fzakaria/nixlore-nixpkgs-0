From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: fix cross-musl testrunner
Date: Sat, 28 Nov 2026 10:11:00 +0000
Message-ID: <592996.rc4726530384@nixpkgs.nixlore.dev>
In-Reply-To: <592996.rc4726511603@nixpkgs.nixlore.dev>
References: <592996@nixpkgs.nixlore.dev> <592996.rc4726511603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592996#discussion_r4726530384
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -165,7 +180,11 @@ stdenv.mkDerivation (finalAttrs: {
>    checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
>    # Neither GCC's libsanitizer nor compiler-rt's sanitizers are built for
>    # musl, so the fuzzcheck-asan and fuzzcheck-ubsan programs cannot be linked.
> -  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [ "TSTRNNR_OPTS=~fuzzcheck-%san" ];
> +  # Also skip test/notify2.test on musl: its multi-threaded Tcl demo harness
> +  # intermittently deadlocks or fails with SQLITE_MISUSE under musl.
> +  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [
> +    "TSTRNNR_OPTS=~fuzzcheck-%san ~%notify2.test"

Ah, I ran into this issue in the context of musl and didn't notice there was already a PR trying to backport a fix. Yeah, I think that way is better.
