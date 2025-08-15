From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Fri, 15 Aug 2025 11:05:11 +0000
Message-ID: <433729.rc2278802497@nixpkgs.nixlore.dev>
In-Reply-To: <433729.patch.609c8799fa2f@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev> <433729.patch.609c8799fa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#discussion_r2278802497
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

I'm not sure about this change. I understood `test-with-nix.nix` as the *entrypoint* for Nix / Lix CI. Are these other CIs making sure to run the complete nixpkgs lib tests with their nix version under test as well?

As it stands right now, just using this entrypoint won't cover all of the lib tests anymore, correct?
