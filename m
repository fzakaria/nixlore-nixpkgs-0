From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Fri, 15 Aug 2025 14:32:21 +0000
Message-ID: <433729.rc2279102005@nixpkgs.nixlore.dev>
In-Reply-To: <433729.rc2278802497@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev> <433729.rc2278802497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#discussion_r2279102005
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
> @@ -18,8 +18,6 @@
>  pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
>    {
>      buildInputs = [
> -      (import ./check-eval.nix)

It would be good to run all the `lib` tests. Not sure if there's a reason we don't. Both Nix and Lix CI also try to evaluate the whole jobset though, so maybe the ideal state is to fold this into that.

> That doesn't mean it was necessarily the wrong version, though - the nix version to evaluate the whole thing could also have been the version "under test" already.

If it's the right version then you don't need this entry point and its overrideable Nix package at all. You'd just eval the tests in whatever ambient environment you happen to have that Nix in. But then Nix and Lix CI couldn't express "run the Nixpkgs `lib` tests with the built version" in a Nix-driven way without duplicating the logic here. Am I missing something?
