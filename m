From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 00:29:15 +0000
Message-ID: <515904.rc3177415008@nixpkgs.nixlore.dev>
In-Reply-To: <515904.patch.79d83d9b68d5@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.patch.79d83d9b68d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3177415008
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +
> +    # Here are the nftables for the routing operations. As you may notice the
> +    # family is "inet" so it handles both IPv4 and IPv6, but there are no rules
> +    # regarding IPv6 traffic, so it gets simply dropped at the end of filter
> +    # chains. That's on purpose as IPv6 has not been tested.
> +    networking.nftables.tables = {
> +      tor = {
> +        enable = config.networking.tor.client.enable;

Instead of the condition being here, perhaps the entire `networking.nftables.tables.tor` should be `mkIf` and this should be literal `true`? Ditto with `tor-router` table.
