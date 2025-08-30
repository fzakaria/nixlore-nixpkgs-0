From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 13:12:57 +0000
Message-ID: <438559.rc2311937119@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2311924912@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2311924912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311937119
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

I asked myself the same questions that you did here and then concluded: The whole "redundant parentheses" is mostly a question of making the code more readable... which is not really a thing for the *linter* to worry about. I think the *formatter* should take care of that, thus I had opened https://github.com/NixOS/nixfmt/issues/330. I also found https://github.com/NixOS/nixfmt/issues/251, which is exactly the scenario you're describing as well.

In general, I think `nixfmt` should establish clear rules on when syntactically redundant parentheses are either added or removed - consistently.

And no, the upstream linter only has a single rule about that to warn about these - I think we should essentially disable this, when `nixfmt` can do it.

All of these thoughts came after I had already worked on a few of these parentheses, so just left the commits in here for now - also a good base to start discussion with.
