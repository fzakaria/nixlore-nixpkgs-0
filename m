From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Wed, 01 Apr 2026 10:55:00 +0000
Message-ID: <481473.rc3021324803@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc3019642976@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc3019642976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r3021324803
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -845,10 +851,20 @@ let
> [...]
>  
> +    # Note: the scripted networking backend consistent of many
> +    # independent services that are linked to the network.target.
> +    # Since there is no daemon (e.g systemd-networkd) that is
> +    # started as part of the system and pulls in network.target.
> +    # Thus, to start these services we link network.target directly
> +    # to multi-user.target, this has the same result.
> +    systemd.targets.network.wantedBy = [ "multi-user.target" ];

> With this fix, a user who has only configured networking.interfaces.eth0.useDHCP = true; will have network-online.target be reached before DHCP has configured an address, which is incorrect for the semantics of network-online.target

Note that this has always been the case. See [dhcpcd.nix:275]( https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/dhcpcd.nix#L275).

> which is incorrect for the semantics of network-online.target. 

What are the semantics? `systemd.special(7)` is pretty vague, it only says  

> This target unit is intended to pull in a service that delays further execution until the network is sufficiently set up. What precisely this requires is left to the implementation of the network managing service.

To me having a functional default gateway seems good enough to be "sufficiently set up". Also, having both DHCP on some interface and a static default gateway on another one seems quite unusual.

Anyway, adding an option to manually specify what interface is required to be "online" makes sense.
