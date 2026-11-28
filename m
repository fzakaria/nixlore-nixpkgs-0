From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: fix cross-musl testrunner
Date: Sat, 28 Nov 2026 12:49:51 +0000
Message-ID: <592996.rc4727054120@nixpkgs.nixlore.dev>
In-Reply-To: <592996.rc4726511603@nixpkgs.nixlore.dev>
References: <592996@nixpkgs.nixlore.dev> <592996.rc4726511603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592996#discussion_r4727054120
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

I rebased onto `staging` and pulled in the fix commit from #580124.

So this should supersede #580124 since it's currently conflicting on `staging`, or if that one ends up getting merged first I'm happy to drop that commit here.
