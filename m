From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Mon, 20 Apr 2026 04:33:11 +0000
Message-ID: <511413.rc3108252527@nixpkgs.nixlore.dev>
In-Reply-To: <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3108252527
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -28,9 +29,62 @@ let
>      */
>      f:
>      lib.mkOverride (opt.highestPrio - 1) (f opt.value);
> +
> +  requiredFeaturesModuleType = {
> +    freeformType = types.attrsOf types.bool;
> +    options = {
> +      devnet = mkOption {

Doesn't have to happen in this PR, but how would you feel about having the test infrastructure look for this being set to true and only starting `vde_plug2tap` if it is? The [current approach](https://github.com/NixOS/nixpkgs/blob/81544468de0d1886f28694ecb2e03bc27b37ecb4/nixos/lib/test-driver/src/test_driver/vlan.py#L133-L141) of just blindly starting `vde_plug2tap` bothers me:

1. We unnecessarily start a `vde_plug2tap` interface for tests that don't need it.
2. We don't actually check if it successfully creates a tap interface vs just crashing.
