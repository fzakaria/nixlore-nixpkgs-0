From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 17:17:49 +0000
Message-ID: <485079.rc2742706809@nixpkgs.nixlore.dev>
In-Reply-To: <485079.patch.7ae6c9bf88b3@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev> <485079.patch.7ae6c9bf88b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#discussion_r2742706809
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -44,9 +45,9 @@ let
> [...]
>    # Remove null values, so we can document optional values that don't end up in the generated TOML file.
>    filterConfig = converge (filterAttrsRecursive (_: v: v != null));
> -  serverConfigFile = settingsFormat.generate "server.toml" (filterConfig cfg.serverSettings);
> -  clientConfigFile = settingsFormat.generate "kanidm-config.toml" (filterConfig cfg.clientSettings);
> -  unixConfigFile = settingsFormat.generate "kanidm-unixd.toml" (filterConfig cfg.unixSettings);
> +  serverConfigFile = settingsFormat.generate "server.toml" (filterConfig cfg.server.settings);
> +  clientConfigFile = settingsFormat.generate "kanidm-config.toml" (filterConfig cfg.client.settings);
> +  unixConfigFile = settingsFormat.generate "kanidm-unixd.toml" (filterConfig cfg.unix.settings);

What if you made these `settings.{client,server,unix}`? That creates a much cleaner user experience.
