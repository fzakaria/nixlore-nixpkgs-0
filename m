From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 28 Nov 2026 05:09:25 +0000
Message-ID: <576051.rc4725619859@nixpkgs.nixlore.dev>
In-Reply-To: <576051.patch.9da891894dd7@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev> <576051.patch.9da891894dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#discussion_r4725619859
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy-multi.nix b/nixos/modules/services/security/oauth2-proxy-multi.nix
> @@ -0,0 +1,417 @@
> [...]
> +        };
> +      };
> +    }) cfg.clients;
> +
> +    services.nginx.virtualHosts = lib.mkIf cfg.configureNginx (
> +      lib.mapAttrs' (client: clientConfig: {
> +        name = clientConfig.domain;
> +        value = {

```suggestion
      lib.mapAttrs' (client: clientConfig:
        lib.nameValuePair clientConfig.domain {
```
