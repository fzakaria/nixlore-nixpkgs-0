From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using `security.dhparams` via `sslDhparam = true`
Date: Tue, 06 Jan 2026 13:44:58 +0000
Message-ID: <452972.rc2664976895@nixpkgs.nixlore.dev>
In-Reply-To: <452972.patch.22f3caf7471f@nixpkgs.nixlore.dev>
References: <452972@nixpkgs.nixlore.dev> <452972.patch.22f3caf7471f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452972#discussion_r2664976895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -202,7 +202,11 @@ let
> [...]
>              ssl_protocols ${cfg.sslProtocols};
>              ${optionalString (cfg.sslCiphers != null) "ssl_ciphers ${cfg.sslCiphers};"}
> -            ${optionalString (cfg.sslDhparam != null) "ssl_dhparam ${cfg.sslDhparam};"}
> +            ${optionalString (cfg.sslDhparam != null && cfg.sslDhparam != false)
> +              "ssl_dhparam ${
> +                if cfg.sslDhparam == true then config.security.dhparams.params.nginx.path else cfg.sslDhparam
> +              };"
> +            }

```suggestion
            ${optionalString (cfg.sslDhparam != false)
              "ssl_dhparam ${
                if cfg.sslDhparam == true then config.security.dhparams.params.nginx.path else cfg.sslDhparam
              };"
            }
```
