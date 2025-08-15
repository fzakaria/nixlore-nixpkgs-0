From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Fri, 15 Aug 2025 15:24:28 +0000
Message-ID: <433729.rc2279244056@nixpkgs.nixlore.dev>
In-Reply-To: <433729.rc2278802497@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev> <433729.rc2278802497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#discussion_r2279244056
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
> @@ -18,8 +18,6 @@
>  pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
>    {
>      buildInputs = [
> -      (import ./check-eval.nix)

> If it's the right version then you don't need this entry point and its overrideable Nix package at all. You'd just eval the tests in whatever ambient environment you happen to have that Nix in.

Maybe that's the case. But it could have also been coming from a different perspective: If the nixpkgs-entrypoint for the lib tests actually results in running these lib tests with *different versions of Nix, from within nixpkgs*, then this entrypoint is *not* enough for Nix/Lix CI, *even if they run the whole thing with the nix version they want to test*. They'd still need a different entrypoint, but *just* to override the nix version for the tests that are run inside a derivation.

That's the perspective that I came from - and maybe that was also the idea when including this `check-eval` stuff, relying only on the eval-nix-version.
