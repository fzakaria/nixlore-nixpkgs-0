From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 18 Jan 2026 21:52:47 +0000
Message-ID: <446307.rc2702753503@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701273037@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701273037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2702753503
X-GitHub-Login: TornaxO7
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

Hm... this doesn't really work with `lib.importJSON` because the default `config.yaml` contains yaml-syntax so `lib.importJSON` fails with a syntax error and I can't find a `importYAML` function.
