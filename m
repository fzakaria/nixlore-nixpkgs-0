From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 05 Jan 2026 21:40:16 +0000
Message-ID: <446307.rc2662881304@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2662144487@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2662144487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2662881304
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -5,26 +5,55 @@
> [...]
> +        "settings"
> +        "general"
> +        "api"
> +        "client"
> +        "credentials_path"
> +      ]
> +      (config: config.services.crowdsec.settings.lapi.credentialsFile)
> +    )

Nice, thank you! I pretty much struggled on this one and got only to this point:
```nix
imports = [
    (lib.mkRemovedOptionModule [ "services" "crowdsec" "localConfig" ]
      "All `services.crowdsec.localConfig.*` options have been move to `services.crowdsec.settings.*`"
    )
    (lib.mkRemovedOptionModule [
      "services"
      "crowdsec"
      "settings"
      "capi"
    ] "Please apply your  changes in `services.crowdsec.settings.general.api.server`")
    (lib.mkRemovedOptionModule [
      "services"
      "crowdsec"
      "settings"
      "lapi"
    ] "Please apply your lapi changes in `services.crowdsec.settings.general.api.client`.")
  ];
```
