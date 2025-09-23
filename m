From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Tue, 23 Sep 2025 23:19:34 +0000
Message-ID: <445544.rc2373660946@nixpkgs.nixlore.dev>
In-Reply-To: <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2373660946
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +      nginx-config-reload =
> +        let
> +          sslServices = map (certName: "acme-${certName}.service") vhostCertNames;
> +          sslOrderRenewServices = map (certName: "acme-order-renew-${certName}.service") vhostCertNames;
> +        in
> +        mkIf (cfg.enableReload || vhostCertNames != [ ]) {
> +          wants = (optionals cfg.enableReload [ "nginx.service" ]);
> +          wantedBy = [ "multi-user.target" ] ++ optionals cfg.enableReload sslServices;

Might as well update this if we're changing the line:
```suggestion
          wantedBy = [ "default.target" ] ++ optionals cfg.enableReload sslServices;
```
