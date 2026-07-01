From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: order tailscaled after network-online.target
Date: Wed, 01 Jul 2026 15:38:12 +0000
Message-ID: <529035.rc3507247295@nixpkgs.nixlore.dev>
In-Reply-To: <529035.patch.71b1e12368eb@nixpkgs.nixlore.dev>
References: <529035@nixpkgs.nixlore.dev> <529035.patch.71b1e12368eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529035#discussion_r3507247295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -144,7 +144,12 @@ in
>      environment.systemPackages = [ cfg.package ]; # for the CLI
>      systemd.packages = [ cfg.package ];
>      systemd.services.tailscaled = {
> -      after = lib.mkIf (config.networking.networkmanager.enable) [ "NetworkManager-wait-online.service" ];
> +      after =
> +        # nm-online hang must not kill nixos-rebuild on NM restart (#180175)
> +        lib.optional config.networking.networkmanager.enable "NetworkManager-wait-online.service"
> +        # `wants` pulls the barrier in so this `after` isn't inert (#527403)

Please make the comment so, that they contain the most relevant information without vising the issues. Also please use direct links.
