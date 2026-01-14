From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tailscale-services: init Tailscale Service configuration module
Date: Wed, 14 Jan 2026 07:05:10 +0000
Message-ID: <465512.rc2689204705@nixpkgs.nixlore.dev>
In-Reply-To: <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev> <465512.patch.a43a31d2774e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512#discussion_r2689204705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
> @@ -0,0 +1,292 @@
> [...]
> +
> +      # Generate serve commands for each endpoint
> +      serveCommands = mapAttrsToList (
> +        endpointKey: target:
> +        let
> +          cmd = mkServeCommand serviceName endpointKey target;
> +        in
> +        "${tailscaleBin} serve --service=svc:${serviceName} ${cmd}"

```suggestion
        endpointKey: target:
        "${tailscaleBin} serve --service=svc:${serviceName} ${mkServeCommand serviceName endpointKey target}"
```
