From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 05 Jan 2026 21:26:24 +0000
Message-ID: <446307.rc2662851475@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2662144487@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2662144487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2662851475
X-GitHub-Login: gaelj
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

I got this part to not crash and give appropriate errors / warnings in my original config (which did not contain lapi / capi sections) with the following:

```nix

    (lib.mkRemovedOptionModule [
      "services"
      "crowdsec"
      "localConfig"
    ] "Please move options from localConfig to `services.crowdsec.settings`.")

    (lib.mkChangedOptionModule [ "services" "crowdsec" "enrollKeyFile" ]
      [ "services" "crowdsec" "settings" "console" "tokenFile" ]
      (config: config.services.crowdsec.enrollKeyFile)
    )
    (lib.mkChangedOptionModule
      [ "services" "crowdsec" "settings" "capi" "credentialsFile" ]
      [
        "services"
        "crowdsec"
        "settings"
        "general"
        "api"
        "server"
        "online_client"
        "credentials_path"
      ]
      (config: config.services.crowdsec.settings.capi.credentialsFile)
    )
    (lib.mkChangedOptionModule
      [ "services" "crowdsec" "settings" "lapi" "credentialsFile" ]
      [
        "services"
        "crowdsec"
        "settings"
        "general"
        "api"
        "client"
        "credentials_path"
      ]
      (config: config.services.crowdsec.settings.lapi.credentialsFile)
    )
```
