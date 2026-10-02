From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amule: 3.0.1 -> 3.1.0; amule-api: init
Date: Fri, 02 Oct 2026 16:01:56 +0000
Message-ID: <568736.rc4167483676@nixpkgs.nixlore.dev>
In-Reply-To: <568736.patch.684c5d29cfb5@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev> <568736.patch.684c5d29cfb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736#discussion_r4167483676
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -264,7 +310,17 @@ in
> [...]
> +        # amuled spawns amuleapi itself, looking it up by this path
> +        ''
> +          crudini --inplace --set "$AMULE_CONF" "AmuleApi" "Path" "${getExe cfg.amuleApiPackage}"
> +        ''
> +        + optionalString (!isNull cfg.AmuleApiAdminPasswordFile) ''
> +          ${getExe cfg.amuleApiPackage} --config-dir=${cfg.dataDir} --no-log-file \
> +            --set-admin-pass="$(cat ${cfg.AmuleApiAdminPasswordFile})"
> +        ''

Read the password separately so startup fails if the secret file is missing or unreadable, instead of silently setting an empty password.

```suggestion
        + optionalString (!isNull cfg.AmuleApiAdminPasswordFile) ''
          AMULE_API_PASSWORD=$(cat -- ${lib.escapeShellArg cfg.AmuleApiAdminPasswordFile})
          ${getExe cfg.amuleApiPackage} \
            --config-dir=${lib.escapeShellArg cfg.dataDir} --no-log-file \
            --set-admin-pass="$AMULE_API_PASSWORD"

          ${getExe cfg.amuleApiPackage} --config-dir=${cfg.dataDir} --no-log-file \
            --set-admin-pass="$(cat ${cfg.AmuleApiAdminPasswordFile})"
        ''
```
