From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon-firewall: Add a module to firewall FODs
Date: Mon, 24 Nov 2025 20:20:17 +0000
Message-ID: <464613.rc2557616566@nixpkgs.nixlore.dev>
In-Reply-To: <464613.patch.7ea17890e596@nixpkgs.nixlore.dev>
References: <464613@nixpkgs.nixlore.dev> <464613.patch.7ea17890e596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464613#discussion_r2557616566
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon-firewall.nix b/nixos/modules/services/system/nix-daemon-firewall.nix
> @@ -0,0 +1,142 @@
> [...]
> +    systemd.services.nix-daemon = {
> +      after = [ "nftables.service" ];
> +      # Add the cgroup ID to a nft set on daemon start
> +      serviceConfig.NFTSet = "cgroup:inet:nix_daemon_firewall:nix_daemon";
> +    };
> +
> +    # Generate nftables rules
> +    networking.nftables.checkRuleset = false; # XXX: Does not work for now, not sure why

I think this is likely because we use lkl for checking ruleset and it uses a fairly old linux kernel that might not support all nftables features that you are using here.
