From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Fri, 15 Aug 2025 17:22:30 +0000
Message-ID: <433729.rc2279537391@nixpkgs.nixlore.dev>
In-Reply-To: <433729.rc2278802497@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev> <433729.rc2278802497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#discussion_r2279537391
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

Hmm, I still feel confused. This entry point takes a `nix`. Nix and Lix CI override it with the package built from their flakes, and treat the success or failure of that derivation to build as representing something about whether their built Nix evaluates the Nixpkgs `lib` tests correctly. That didn’t work as expected before this PR, and now it does. The “host” Nix is just whatever the CI system uses and is unrelated to the Nix‐under‐test, so checking its evaluation behaviour is not useful.
