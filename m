From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 10:25:13 +0000
Message-ID: <440943.rc2329819519@nixpkgs.nixlore.dev>
In-Reply-To: <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev> <440943.patch.5924e34b2e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#discussion_r2329819519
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

https://github.com/haylinmoore/nixpkgs/blob/7238b0acfa40a2cfa4ca248eb58a546c57c4c4f7/lib/types.nix#L231L239

ok this is a weird one...

imho it'd nice if `ip` type can infer the underlying address family and embed the concrete type under `payload` so that we don't need [smth like `addrTypeDynamic` anymore](https://github.com/NixOS/nixpkgs/pull/440943/files#diff-0880fae3bbdeb321ece213e5fdb68064fc7eade20cdcfd27b14268e811e36d77R102).

if we are aiming for treewide adoption of `ip` type, this would make it a lot more pleasant to migrate and no need for `addrTypeDynamic`-like boilerplate
```suggestion
            functor = defaultFunctor "ip" // { ... /* i haven't figure this out yet :< */ };
          };
```
