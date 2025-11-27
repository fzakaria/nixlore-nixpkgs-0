From: "kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tailscale-services: init Tailscale Service configuration module
Date: Thu, 27 Nov 2025 18:55:10 +0000
Message-ID: <465512.rc2569781136@nixpkgs.nixlore.dev>
In-Reply-To: <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev> <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512#discussion_r2569781136
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
> @@ -0,0 +1,276 @@
> [...]
> +      advertiseCommand = "${tailscaleBin} serve advertise svc:${serviceName}";
> +
> +      allCommands = serveCommands ++ optional serviceCfg.tun tunCommand ++ [ advertiseCommand ];
> +    in
> +    pkgs.writeShellScript "tailscale-service-${serviceName}" ''
> +      set -e
> +
> +      # Wait for tailscaled to be ready

Added in b63587b
