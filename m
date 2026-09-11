From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: allow virtual network DHCP requests
Date: Fri, 11 Sep 2026 17:09:12 +0000
Message-ID: <498177.rc3991603619@nixpkgs.nixlore.dev>
In-Reply-To: <498177.patch.4cff0e1b267c@nixpkgs.nixlore.dev>
References: <498177@nixpkgs.nixlore.dev> <498177.patch.4cff0e1b267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498177#discussion_r3991603619
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -176,6 +176,16 @@ in
> [...]
> +        # ve-*: nspawn --network-veth
> +        iifname "ve-*" udp dport 67 accept comment "systemd-nspawn veth DHCP server"
> +        # vz-*: nspawn --network-zone
> +        iifname "vz-*" udp dport 67 accept comment "systemd-nspawn zone DHCP server"
> +        # vt-*: vmspawn TAP
> +        iifname "vt-*" udp dport 67 accept comment "systemd-vmspawn TAP DHCP server"
> +        # ns-*: nsresourced network namespaces.
> +        iifname "ns-*" udp dport 67 accept comment "systemd-nsresourced DHCP server"

Here too.
