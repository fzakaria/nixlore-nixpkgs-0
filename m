From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 13 Dec 2025 17:03:14 +0000
Message-ID: <446307.rc2616416609@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2616416609
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -524,123 +495,152 @@ in
> [...]
> +              usesHub = cfg.hub != { };
> +              onlineApiCredentialsAreSet =
> +                builtins.hasAttr "api" cfg.settings.general
> +                && builtins.hasAttr "server" cfg.settings.general.api
> +                && builtins.hasAttr "online_client" cfg.settings.general.api.server
> +                && builtins.hasAttr "credentials_path" cfg.settings.general.api.server.online_client;
> +            in
> +            usesHub && onlineApiCredentialsAreSet;

I think the assertion does not properly check and handle the case where the user does not want to use the hub:
- Since `cfg.hub` is populated by default with values (see below), the condition `cfg.hub` is in practice always true
  - `nixos-option services.crowdsec.hub` indicates that the set is not empty (`{ appSecConfigs = [ ]; appSecRules = [ ]; branch = "master"; ... }`) even though I did not define anything in `services.crowdsec.hub`
  - Even doing something like `hub = lib.mkForce {}` does not empty the option
- If we suppose that we correct the `usesHub` condition, the assertion will fail if `usesHub` is false (because `false && ... == false`)
  - The assertion should instead probably be something like: `!(useHub && !onlineApiCredentialsAreSet)`
