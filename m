From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Wed, 22 Apr 2026 06:12:35 +0000
Message-ID: <511413.rc3121913379@nixpkgs.nixlore.dev>
In-Reply-To: <511413.rc3108252527@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.rc3108252527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3121913379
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

@tfc, this got me curious if we could live without `/dev/net/tun`, and it turns out that we can! Please see my POC over on https://github.com/NixOS/nixpkgs/pull/512268
