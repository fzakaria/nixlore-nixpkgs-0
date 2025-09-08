From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 10:25:29 +0000
Message-ID: <440943.rc2329820143@nixpkgs.nixlore.dev>
In-Reply-To: <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2329820143
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -220,6 +220,43 @@ checkConfigError 'A definition for option .* is not of type .path in the Nix sto
> [...]
> +checkConfigOutput '"::"' config.ipv6.ok9 ./types.nix
> +checkConfigOutput '"::ffff:192.0.2.1"' config.ipv6.ok10 ./types.nix
> +checkConfigOutput '"::192.0.2.33"' config.ipv6.ok11 ./types.nix
> +checkConfigOutput '"64:ff9b::192.0.2.33"' config.ipv6.ok12 ./types.nix
> +checkConfigOutput '"2001:0DB8:0000:0000:0000:FF00:0042:8329"' config.ipv6.ok13 ./types.nix
> +# Invalid IPv6 addresses
> +checkConfigError "${IPV6_TYPE_ERROR}\"\"" config.ipv6.bad1 ./types.nix
> +checkConfigError "${IPV6_TYPE_ERROR}\"gg::1\"" config.ipv6.bad2 ./types.nix

gg
