From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Wed, 01 Apr 2026 06:13:12 +0000
Message-ID: <481473.rc3019994638@nixpkgs.nixlore.dev>
In-Reply-To: <481473.rc3019642976@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.rc3019642976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r3019994638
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

Uhm, I will try to see if this works. Only `network-local-command.service` the `*-netdev.service`s should be pulled into `multi-user.target` as the `network-addresses-*.service`s are asynchronous.
