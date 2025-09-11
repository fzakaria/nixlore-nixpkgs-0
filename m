From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zapret: mention that `blockcheck` requires `nftables` or `iptables`
Date: Thu, 11 Sep 2025 11:37:39 +0000
Message-ID: <442016.rc2340351245@nixpkgs.nixlore.dev>
In-Reply-To: <442016.patch.81591c99148b@nixpkgs.nixlore.dev>
References: <442016@nixpkgs.nixlore.dev> <442016.patch.81591c99148b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442016#discussion_r2340351245
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -37,7 +37,7 @@ in
>          Specify the bypass parameters for Zapret binary.
>          There are no universal parameters as they vary between different networks, so you'll have to find them yourself.
>  
> -        This can be done by running the `blockcheck` binary from zapret package, i.e. `nix-shell -p zapret --command blockcheck`.
> +        This can be done by running the `blockcheck` binary from zapret package, i.e. `nix-shell -p iptables -p zapret --command blockcheck`.

```suggestion
        This can be done by running the `blockcheck` binary from zapret package, i.e. `nix-shell -p iptables zapret --command blockcheck`.
```
you don't need a second -p arg
