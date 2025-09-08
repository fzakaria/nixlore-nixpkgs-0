From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 10:52:02 +0000
Message-ID: <440943.rc2329877600@nixpkgs.nixlore.dev>
In-Reply-To: <440943.rc2329819519@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.rc2329819519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2329877600
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1586,6 +1586,63 @@ let
> [...]
> +          };
> +          ip = mkOptionType {
> +            name = "IP address";
> +            description = "valid IPv4 or IPv6 address";
> +            descriptionClass = "conjunction";
> +            check = x: isIpv6 x || isIpv4 x;
> +            inherit (str) merge;
> +          };

ahh got it, consider this non-blocking then

tho i still think it'd be cool to have `ip` be able to get underlying address family directly :)
