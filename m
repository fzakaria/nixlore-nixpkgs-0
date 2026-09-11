From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: allow virtual network DHCP requests
Date: Fri, 11 Sep 2026 17:08:59 +0000
Message-ID: <498177.rc3991601555@nixpkgs.nixlore.dev>
In-Reply-To: <498177.patch.4cff0e1b267c@nixpkgs.nixlore.dev>
References: <498177@nixpkgs.nixlore.dev> <498177.patch.4cff0e1b267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498177#discussion_r3991601555
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
> @@ -150,6 +150,16 @@ let
> [...]
> +    # ve-+: nspawn --network-veth
> +    ip46tables -A nixos-fw -i ve-+ -p udp --dport 67 -j nixos-fw-accept
> +    # vz-+: nspawn --network-zone
> +    ip46tables -A nixos-fw -i vz-+ -p udp --dport 67 -j nixos-fw-accept
> +    # vt-+: vmspawn TAP
> +    ip46tables -A nixos-fw -i vt-+ -p udp --dport 67 -j nixos-fw-accept
> +    # ns-+: nsresourced network namespaces.
> +    ip46tables -A nixos-fw -i ns-+ -p udp --dport 67 -j nixos-fw-accept

All these rules should probably be gated on `lib.optionalString config.systemd.network.enable`
