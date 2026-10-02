From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Fri, 02 Oct 2026 19:05:30 +0000
Message-ID: <568736.rc4168921623@nixpkgs.nixlore.dev>
In-Reply-To: <568736.patch.684c5d29cfb5@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev> <568736.patch.684c5d29cfb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#discussion_r4168921623
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -264,7 +310,17 @@ in
> [...]
>          WEB_PASSWORD=$(cat ${cfg.WebServerPasswordFile} | md5sum | cut -d ' ' -f 1)
>          crudini --inplace --set "$AMULE_CONF" "WebServer" "Password" "$WEB_PASSWORD"
> -      '';
> +      ''
> +      + optionalString amuleApiEnabled (
> +        # amuled spawns amuleapi itself, looking it up by this path
> +        ''
> +          crudini --inplace --set "$AMULE_CONF" "AmuleApi" "Path" "${getExe cfg.amuleApiPackage}"

Copy the configured EC port into `amuleapi.conf` so the API can connect when the daemon uses a port other than 4712.

```suggestion
          crudini --inplace --set "$AMULE_CONF" "AmuleApi" "Path" "${getExe cfg.amuleApiPackage}"

          AMULE_API_CONF=${lib.escapeShellArg "${cfg.dataDir}/amuleapi.conf"}
          if [ ! -e "$AMULE_API_CONF" ]; then
            install -m 600 /dev/null "$AMULE_API_CONF"
          fi
          crudini --inplace --set "$AMULE_API_CONF" "EC" "Port" \
            "${toString cfg.settings.ExternalConnect.ECPort}"
```
