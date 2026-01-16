From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 16 Jan 2026 15:18:03 +0000
Message-ID: <446307.rc2698919391@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2698919391
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +                builtins.hasAttr "api" cfg.settings.general
> +                && builtins.hasAttr "server" cfg.settings.general.api
> +                && builtins.hasAttr "online_client" cfg.settings.general.api.server
> +                && builtins.hasAttr "credentials_path" cfg.settings.general.api.server.online_client;
> +            in
> +            !usesHub || (usesHub && onlineApiCredentialsAreSet);
> +
> +          message = "`config.services.crowdsec.settings.general.api.server.online_client.credentials_path` needs to set.";

```suggestion
          message = "`config.services.crowdsec.settings.general.api.server.online_client.credentials_path` needs to be set.";
```
