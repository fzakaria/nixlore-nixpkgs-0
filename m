From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 10:44:14 +0000
Message-ID: <440943.rc2329861208@nixpkgs.nixlore.dev>
In-Reply-To: <440943.rc2329819519@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.rc2329819519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2329861208
X-GitHub-Login: haylinmoore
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

I don't think the ability for ip to expose the underlying address family would fix the need for addrTypeDynamic. I was using that when I wanted to gate to a specific one of the types and just make it easy to swap which one. This would help in situations like the Route ipv6 next-hop
```
inet = "inet" + (if lib.types.address.ipv6.check route.via then "6" else "");
```
