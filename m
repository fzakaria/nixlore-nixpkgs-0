From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Thu, 12 Nov 2026 00:41:50 +0000
Message-ID: <583440.rc4544851936@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4544851936
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,230 @@
> [...]
> +            type = lib.types.str;
> +            default = "http://${cfg.settings.HOST}:${toString cfg.settings.PORT}";
> +            defaultText = lib.literalExpression ''"http://''${config.services.ghostfolio.settings.HOST}:''${toString config.services.ghostfolio.settings.PORT}"'';
> +            description = ''
> +              The public URL of the Ghostfolio instance.
> +              Set this explicitly when deploying behind a reverse proxy.
> +            '';
> +          };

`HOST` may not be a reachable URL. With the current defaults, `ROOT_URL` becomes `http://0.0.0.0:3333`. Let's keep them separate.


```suggestion
          ROOT_URL = lib.mkOption {
            type = lib.types.str;
            default = "http://localhost:${toString cfg.settings.PORT}";
            defaultText = lib.literalExpression ''
              "http://localhost:''${toString config.services.ghostfolio.settings.PORT}"
            '';
            description = ''
              The public URL of the Ghostfolio instance.
              Set this explicitly when deploying behind a reverse proxy.
            '';
          };
```
