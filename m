From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Tue, 10 Nov 2026 03:17:09 +0000
Message-ID: <583440.rc4520734316@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4520734316
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,204 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = cfg.redis.createLocally -> cfg.redis.host == "localhost";
> +        message = "services.ghostfolio.redis.host must be localhost when services.ghostfolio.redis.createLocally is enabled";
> +      }
> +    ];
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];

`settings.PORT` can override `cfg.port`, but here we still use `cfg.port`. This can open the wrong port. 

```suggestion
    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ settings.PORT ];
```
