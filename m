From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Tue, 23 Sep 2025 23:20:44 +0000
Message-ID: <445544.rc2373662471@nixpkgs.nixlore.dev>
In-Reply-To: <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2373662471
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +      # of certs end-to-end.
> +      nginx-config-reload =
> +        let
> +          sslServices = map (certName: "acme-${certName}.service") vhostCertNames;
> +          sslOrderRenewServices = map (certName: "acme-order-renew-${certName}.service") vhostCertNames;
> +        in
> +        mkIf (cfg.enableReload || vhostCertNames != [ ]) {
> +          wants = (optionals cfg.enableReload [ "nginx.service" ]);

style: don't need the parenthesis

```suggestion
          wants = optionals cfg.enableReload [ "nginx.service" ];
```
