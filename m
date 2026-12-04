From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [26.05] gitea: 1.27.3 -> 28.4.0
Date: Fri, 04 Dec 2026 12:09:12 +0000
Message-ID: <591472.rc4799586893@nixpkgs.nixlore.dev>
In-Reply-To: <591472.rc4788852740@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev> <591472.rc4788852740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472#discussion_r4799586893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -503,16 +499,9 @@ in
> [...]
>                  ROOT_URL = mkOption {
> -                  type = types.str;
> -                  default = "http://${cfg.settings.server.DOMAIN}:${toString cfg.settings.server.HTTP_PORT}/";
> -                  defaultText = literalExpression ''"http://''${config.services.gitea.settings.server.DOMAIN}:''${toString config.services.gitea.settings.server.HTTP_PORT}/"'';
> +                  type = types.nullOr types.str;
> +                  default = null;
>                    description = "Full public URL of gitea server.";
>                  };

It is sadly not feasible to backport the security patches. Alternatively I could have marked the package broken which probably would have the same result for you.
