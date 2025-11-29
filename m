From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon-firewall: Add a module to firewall FODs
Date: Sat, 29 Nov 2025 20:32:42 +0000
Message-ID: <464613.rc2573177640@nixpkgs.nixlore.dev>
In-Reply-To: <464613.rc2557616566@nixpkgs.nixlore.dev>
References: <464613@nixpkgs.nixlore.dev> <464613.rc2557616566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464613#discussion_r2573177640
X-GitHub-Login: dasJ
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

I found an option: [671b0b7](https://github.com/NixOS/nixpkgs/pull/464613/commits/671b0b7ea6569ecc3e188d35c3061d1298b0a06c)
