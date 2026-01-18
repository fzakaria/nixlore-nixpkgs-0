From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 18 Jan 2026 17:23:55 +0000
Message-ID: <446307.rc2702584235@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701273037@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701273037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2702584235
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +            in
> +            !usesHub || (usesHub && onlineApiCredentialsAreSet);
> +
> +          message = "`config.services.crowdsec.settings.general.api.server.online_client.credentials_path` needs to be set.";
> +        }
> +      ];
> +
> +      services.crowdsec.settings.general = rec {

The user is free to override any option, even Nixpkgs-specifc ones. We only try to provide defaults that work.
