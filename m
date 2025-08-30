From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 14:44:57 +0000
Message-ID: <438559.rc2311969628@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2311924912@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2311924912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311969628
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -104,9 +104,9 @@ let
> [...]
>              config.networking.primaryIPAddress != ""
>            ) "${config.networking.primaryIPAddress} ${hostnames}"
> -          + optionalString (config.networking.primaryIPv6Address != "") (
> -            "${config.networking.primaryIPv6Address} ${hostnames}"
> -          )
> +          + optionalString (
> +            config.networking.primaryIPv6Address != ""
> +          ) "${config.networking.primaryIPv6Address} ${hostnames}"

Based on the discussion in https://github.com/NixOS/nixfmt/issues/330, I'm guessing we'll need to open discussions with `nixf-diagnose` regarding:

1. Implementing auto-fix for some specific lints.
2. Separating the "redundant parentheses" rule into subcategories, that we can selectively ignore.
3. Adding an "enforce clarifying parentheses" rule for specific scenarios
   (i.e. when using `or` in a list or function argument).

IDK whether these should be general "toggle the rule in _x_ scenario" subcategories, or if it is fine to just have a "except when it comes to `or`" option. OTTOMH, that is the only scenario where clarifying parentheses are universally uncontroversial.
