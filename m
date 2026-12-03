From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [26.05] gitea: 1.27.3 -> 28.4.0
Date: Thu, 03 Dec 2026 17:39:47 +0000
Message-ID: <591472.rc4788852740@nixpkgs.nixlore.dev>
In-Reply-To: <591472.patch.da0b1da5bc97@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev> <591472.patch.da0b1da5bc97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472#discussion_r4788852740
X-GitHub-Login: D4ndellion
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

This broke my build and surely should not have been backported to 26.05?

I've been without upgrades for a week (and ironically stuck with an old gitea version, along with all other important updates) because of this.
