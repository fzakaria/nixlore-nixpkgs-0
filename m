From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Thu, 26 Feb 2026 12:31:15 +0000
Message-ID: <493244.rc2858763410@nixpkgs.nixlore.dev>
In-Reply-To: <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev> <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#discussion_r2858763410
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -436,6 +436,82 @@ let
> [...]
> +            client.wait_until_succeeds("ip addr show dev ipvlan1 | grep -q '192.168.1'")
> +            client.wait_until_succeeds("ip addr show dev ipvlan2 | grep -q '192.168.1'")
> +
> +        with subtest("Print lots of diagnostic information"):
> +            router.log("**********************************************")
> +            router.succeed("ip addr >&2")
> +            router.succeed("ip route >&2")
> +            router.execute("iptables-save >&2")

```suggestion
```
