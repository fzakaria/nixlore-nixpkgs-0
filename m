From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Mon, 01 Sep 2025 10:17:13 +0000
Message-ID: <438559.rc2313535193@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2311924912@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2311924912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2313535193
X-GitHub-Login: wolfgangwalther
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

> > And no, the upstream linter only has a single rule about that to warn about these - I think we should essentially disable this, when `nixfmt` can do it.
> 
> Would be easy to add more "rules" in nixf according to your feedback.

That's great to hear. I'd probably start with:
- One rule to remove all redundant parentheses, except around `... or ...` constructs.
- One rule to add parentheses around `... or ...` constructs (essentially https://github.com/NixOS/nixfmt/issues/251)

And then when we do this across all of Nixpkgs, we might find more cases where parentheses should be kept.
