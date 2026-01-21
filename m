From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tailscale-services: init Tailscale Service configuration module
Date: Wed, 21 Jan 2026 09:42:34 +0000
Message-ID: <465512.rc2711753875@nixpkgs.nixlore.dev>
In-Reply-To: <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev> <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512#discussion_r2711753875
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
> @@ -0,0 +1,292 @@
> [...]
> +
> +      # Add TUN mode if enabled
> +      tunCommand = optionalString serviceCfg.tun "${tailscaleBin} serve --service=svc:${serviceName} --tun";
> +
> +      # Advertise the service
> +      advertiseCommand = "${tailscaleBin} serve advertise svc:${serviceName}";
> +
> +      allCommands = serveCommands ++ optional serviceCfg.tun tunCommand ++ [ advertiseCommand ];

Setting it up with all these individual commands seems a lot more convoluted than doing `tailscale serve set-config` with a nix-generated config file: https://tailscale.com/kb/1552/tailscale-services#configure-a-service-host-using-a-configuration-file
