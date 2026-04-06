From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Mon, 06 Apr 2026 17:11:56 +0000
Message-ID: <469813.rc3040638586@nixpkgs.nixlore.dev>
In-Reply-To: <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev> <469813.patch.4e861c2161d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#discussion_r3040638586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -344,28 +221,30 @@ in
> [...]
> +          cfg.settings.appservice.port or null != null && cfg.settings.appservice.address or "" != "";
> +        message = "services.mautrix-discord.settings.appservice.{port,address} must be set.";
> +      }
> +      {
> +        assertion = cfg.settings.appservice.database.uri or "" != "";
> +        message = "services.mautrix-discord.settings.appservice.database.uri must be set.";
>        }
>      ];

I do not think it is good style to assert that every option is set. We should not set defaults for those options and mention this in the manual.
