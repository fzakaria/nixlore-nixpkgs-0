From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/reaction: init
Date: Sat, 13 Dec 2025 14:14:03 +0000
Message-ID: <468019.rc2616330746@nixpkgs.nixlore.dev>
In-Reply-To: <468019.rc2613791180@nixpkgs.nixlore.dev>
References: <468019@nixpkgs.nixlore.dev> <468019.rc2613791180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468019#discussion_r2616330746
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
> @@ -0,0 +1,194 @@
> [...]
> +        Example config permitting `iptables` and `journalctl` use
> +
> +        ```nix
> +        {
> +          # allows reading journal logs of processess
> +          users.users.reaction.extraGroups = [ "systemd-journal" ];
> +          # allows modifying ip firewall rules
> +          systemd.services.reaction.AmbientCapabilities = [ "CAP_NET_ADMIN" ];

I think it's fine! It will most probably work with iptables, ipset and nftables, so that's a win. Still better than running as root I guess :)
