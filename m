From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Thu, 26 Feb 2026 15:45:54 +0000
Message-ID: <493244.rc2859785405@nixpkgs.nixlore.dev>
In-Reply-To: <493244.rc2858771522@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev> <493244.rc2858771522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#discussion_r2859785405
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -436,6 +436,82 @@ let
> [...]
> +      nodes.client =
> +        { pkgs, ... }:
> +        {
> +          environment.systemPackages = [ pkgs.iptables ]; # to debug firewall rules
> +          virtualisation.interfaces.enp1s0.vlan = 1;
> +          networking = {
> +            useNetworkd = networkd;
> +            firewall.logReversePathDrops = true; # to debug firewall rules

not needed, I removed it.
