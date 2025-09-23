From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: allow adding new ACME certificates without nginx restart
Date: Tue, 23 Sep 2025 23:04:10 +0000
Message-ID: <445544.rc2373641158@nixpkgs.nixlore.dev>
In-Reply-To: <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
References: <445544@nixpkgs.nixlore.dev> <445544.patch.b3a76d495ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445544#discussion_r2373641158
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1491,164 +1491,194 @@ in
> [...]
> +            }
> +          ) (filter (vhostConfig: vhostConfig.useACMEHost == null) acmeEnabledVhosts)
> +          ++ map (
> +            vhostConfig:
> +            nameValuePair vhostConfig.useACMEHost {
> +              reloadServices = [ "nginx.service" ];
> +            }
> +          ) (filter (vhostConfig: vhostConfig.useACMEHost != null) acmeEnabledVhosts);

Style nit:

Use `optionalAttrs` to make it clearer (IMO) we're generating the same thing with tweaks based on the vhost config:
```suggestion
        acmePairs =
          lib.forEach acmeEnabledVhosts (
            vhostConfig:
            let
              hasRoot = vhostConfig.acmeRoot != null;
            in
            nameValuePair vhostConfig.serverName {
              reloadServices = [ "nginx.service" ];
            } // lib.optionalAttrs (vhostConfig.useACMEHost != null) {
              group = mkDefault cfg.group;

              # if acmeRoot is null inherit config.security.acme
              # Since config.security.acme.certs.<cert>.webroot's own default value
              # should take precedence set priority higher than mkOptionDefault
              webroot = mkOverride (if hasRoot then 1000 else 2000) vhostConfig.acmeRoot;

              # Also nudge dnsProvider to null in case it is inherited
              dnsProvider = mkOverride (if hasRoot then 1000 else 2000) null;

              extraDomainNames = vhostConfig.serverAliases;

              # Filter for enableACME-only vhosts. Don't want to create dud certs
            }
          );
```
(re `forEach`: feel free to keep map)
