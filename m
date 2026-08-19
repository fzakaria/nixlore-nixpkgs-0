From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 19 Aug 2026 08:12:05 +0000
Message-ID: <456521.rc3811206307@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3806073912@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3806073912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3811206307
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

The test files are testing specific functionality. The tests were just the clearest usage/example I could link you

Here's a link for the `ResolveToken` method on the `Configuration` struct inside the working code. The godoc comment helps explain what it does.
https://github.com/pterodactyl/wings/blob/d6116827313dae176ddf4741e233554392993398/config/config.go#L414-L422

As long as you set the env var to `file:///the/path/to/secret` or nix level `"file://${theNixVar}";` it'll read it, we don't need to template raw values into the config.

We should also use systemd's `LoadCredential` feature to ensure the service has access to the secret files.

We can define a `services.pterodactyl.wings.secrets.tokenIDFile` and `services.pterodactyl.wings.secrets.tokenFile` etc and when those are set we can auto define `services.pterodactyl.wings.settings.token_id = "file://${cfg.secrets.tokenIDFile}";` etc.
