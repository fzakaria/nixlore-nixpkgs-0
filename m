From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/tests/test-with-nix: run misc.nix and fetchers.nix tests in the derivation
Date: Fri, 15 Aug 2025 11:09:00 +0000
Message-ID: <433729.rc2278807105@nixpkgs.nixlore.dev>
In-Reply-To: <433729.rc2278802497@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev> <433729.rc2278802497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729#discussion_r2278807105
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
> @@ -18,8 +18,6 @@
>  pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
>    {
>      buildInputs = [
> -      (import ./check-eval.nix)

> just using this entrypoint won't cover all of the lib tests anymore

Quite the contrary. The fact that this was doing an `import` rather than running nix in the derivation lead to us not running all the tests, because `check-eval.nix` was evaluated with the nix that is evaluating the `nixpkgs-lib-tests-nix-${nix.version}` derivation (and that is not what we want to test).
