From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vaultwarden: add configureNginx+configurePostgres options
Date: Wed, 10 Dec 2025 23:01:21 +0000
Message-ID: <469132.rc2608508856@nixpkgs.nixlore.dev>
In-Reply-To: <469132.patch.25729b3bfd18@nixpkgs.nixlore.dev>
References: <469132@nixpkgs.nixlore.dev> <469132.patch.25729b3bfd18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469132#discussion_r2608508856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -210,100 +224,153 @@ in
> [...]
> +        upstreams.vaultwarden.servers."127.0.0.1:${toString cfg.config.ROCKET_PORT}" = { };
> +        virtualHosts.${cfg.domain} = {
> +          forceSSL = true;
> +          locations = {
> +            "/".proxyPass = "http://vaultwarden";
> +            "= /notifications/anonymous-hub" = {
> +              proxyPass = "http://vaultwarden";
> +              proxyWebsocket = true;

```suggestion
              proxyWebsockets = true;
```
