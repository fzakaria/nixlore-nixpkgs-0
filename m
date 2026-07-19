From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Sun, 19 Jul 2026 00:26:05 +0000
Message-ID: <445238.rc3609486428@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.a806564331be@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.a806564331be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r3609486428
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,270 @@
> [...]
> +        "wanderer.service"
> +        "wanderer-web.service"
> +      ];
> +      serviceConfig = {
> +        Environment = [ "MEILI_URL=${cfg.services.meilisearch.url}" ];
> +        EnvironmentFile = cfg.secretsFile;
> +      };
> +    };

I don't think we should be messing with this. Afaik we can set `wants` in wanderer.service and wanderer-web.service` instead.

As for MEILI_URL and MEILI_MASTER_KEY, we already have options for that in meilisearch's module, which people can configure themselves
