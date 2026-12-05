From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [26.05] gitea: 1.27.3 -> 28.4.0
Date: Sat, 05 Dec 2026 23:05:46 +0000
Message-ID: <591472.rc4813874509@nixpkgs.nixlore.dev>
In-Reply-To: <591472.rc4788852740@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev> <591472.rc4788852740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472#discussion_r4813874509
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

What do you mean? Could you not just have kept the module as is/compatible while updating the package?

I don't see how the change is related, the DOMAIN->ROOT_URL seems to have been handled?

In my specific case I even had ROOT_URL set, it just killed eval because the DOMAIN option was removed.
