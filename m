From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tailscale-services: init Tailscale Service configuration module
Date: Wed, 14 Jan 2026 07:07:44 +0000
Message-ID: <465512.rc2689212973@nixpkgs.nixlore.dev>
In-Reply-To: <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev> <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512#discussion_r2689212973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
> @@ -0,0 +1,292 @@
> [...]
> +      ${concatStringsSep "\n" (map (cmd: "run_with_retry ${cmd}") allCommands)}
> +    '';
> +
> +  # Generate the cleanup script for stopping a service
> +  mkCleanupScript =
> +    serviceName: serviceCfg:
> +    let
> +      tailscaleBin = "${config.services.tailscale.package}/bin/tailscale";

We have this already above, please move it in an outer let in.
