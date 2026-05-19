From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Tue, 19 May 2026 08:16:24 +0000
Message-ID: <510662.rc3264703421@nixpkgs.nixlore.dev>
In-Reply-To: <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev> <510662.patch.61a0ad6c20b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3264703421
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
> @@ -177,83 +123,50 @@ in
> [...]
> -
> -        umask $old_umask
> -      ''
> -      + lib.optionalString (cfg.package ? alembic) ''
> -        # run automatic database init and migration scripts
> -        ${cfg.package.alembic}/bin/alembic -x config='${settingsFile}' upgrade head
> +        cp ${settingsFile} ${runtimeSettingsFile}
> +        chmod 660 ${runtimeSettingsFile}

I think we should add, like, other mautrix modules, registration file generation
```bash
if [ ! -f '${registrationFile}' ]; then
          ${cfg.package}/bin/mautrix-signal \
            --generate-registration \
            --config='${settingsFile}' \
            --registration='${registrationFile}'
        fi
        chmod 640 ${registrationFile}
```
