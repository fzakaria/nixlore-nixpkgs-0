From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 06:51:35 +0000
Message-ID: <566901.rc4374634306@nixpkgs.nixlore.dev>
In-Reply-To: <566901.rc4282695125@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.rc4282695125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4374634306
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -201,6 +201,49 @@
> [...]
> +    ```nix
> +    {
> +      # iptables firewall needs "podman+", nftables needs "podman*"
> +      networking.firewall.interfaces."podman${if config.networking.nftables.enable then "*" else "+"}" = {
> +        allowedUDPPorts = [ 53 ];
> +        allowedTCPPorts = [ 53 ];
> +      };
> +    }

Agreed that marking would be the proper fix, but containers/netavark#977 has been open since 2024 with no implementation, and upstream hasn't decided between a mark and a user chain. Until then, iptables-firewall users lose DNS in custom networks and compose networks. That used to work because netavark's iptables driver inserted its DNS accept rule at the top of `filter INPUT`, ahead of `nixos-fw`. The nftables driver uses its own table, so the NixOS drop still applies.

netavark names bridges `podman1`, `podman2`, ... unless an interface name is given explicitly, so a wildcard covers exactly what it creates on its own, compose included. People who set interface names have already chosen to manage them. The exposure is only port 53 on podman bridges, which the module already opens on `podman0` when its DNS is enabled.

How about putting the wildcard in the module behind an option that defaults to on, and switching to the mark once netavark ships it? This snippet could then shrink to a note about explicitly named interfaces.
