From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:39:09 +0000
Message-ID: <456521.rc3806073912@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806073912
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
> @@ -0,0 +1,427 @@
> [...]
> +        replace-secret '@TOKEN_ID@' ${lib.escapeShellArg cfg.tokenIdFile} ${cfg.rootDir}/config.yml
> +      ''}
> +
> +      ${lib.optionalString (cfg.tokenFile != null) ''
> +        replace-secret '@TOKEN@' ${lib.escapeShellArg cfg.tokenFile} ${cfg.rootDir}/config.yml
> +      ''}
> +    '';
> +  };

I dont think the secret replace is necessary

https://github.com/pterodactyl/wings/blob/d6116827313dae176ddf4741e233554392993398/config/config_token_test.go#L45-L46
