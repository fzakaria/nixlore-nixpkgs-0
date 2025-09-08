From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podman: set firewall_backend to system firewall backend
Date: Mon, 08 Sep 2025 20:15:26 +0000
Message-ID: <436296.rc2331268508@nixpkgs.nixlore.dev>
In-Reply-To: <436296.patch.caa850c1a22d@nixpkgs.nixlore.dev>
References: <436296@nixpkgs.nixlore.dev> <436296.patch.caa850c1a22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436296#discussion_r2331268508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -235,7 +235,10 @@ in
>        virtualisation.containers = {
>          enable = true; # Enable common /etc/containers configuration
>          containersConf.settings = {
> -          network.network_backend = "netavark";
> +          network = {
> +            network_backend = "netavark";
> +            firewall_backend = if config.networking.nftables.enable then "nftables" else "iptables";

Shouldn't this be firewall_driver ?
