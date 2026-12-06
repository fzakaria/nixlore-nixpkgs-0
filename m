From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [26.05] gitea: 1.27.3 -> 28.4.0
Date: Sun, 06 Dec 2026 22:12:54 +0000
Message-ID: <591472.rc4819124981@nixpkgs.nixlore.dev>
In-Reply-To: <591472.rc4788852740@nixpkgs.nixlore.dev>
References: <591472@nixpkgs.nixlore.dev> <591472.rc4788852740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591472#discussion_r4819124981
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

It was removed because upstream ignores it now https://blog.gitea.com/release-of-28.0.0/#%EF%B8%8F-self-registration-is-off-by-default-and-server-domain-is-ignored-39400 and deriving ROOT_URL from DOMAIN is not save because through other proxies the protocol could be https (unlike the fathered in http default).
So instead of best-effort-guessing, I turned the way to just make people think about this and make them migrate. Setting this wrong just prevents Gitea from working via the web ui, too, so this just fails early, instead of after the deployment.
