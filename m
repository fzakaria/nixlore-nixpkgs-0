From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/szurubooru: load secrets with systemd credentials + config permissions
Date: Wed, 03 Dec 2025 15:50:22 +0000
Message-ID: <427525.rc2585663715@nixpkgs.nixlore.dev>
In-Reply-To: <427525.patch.0b7b06b46b2e@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev> <427525.patch.0b7b06b46b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525#discussion_r2585663715
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
> @@ -299,19 +299,29 @@ in
> [...]
> +          export SZURUBOORU_DATABASE_PASSWORD="$(<$CREDENTIALS_DIRECTORY/database)"
>            ${lib.optionalString (cfg.server.settings.smtp.passFile != null) ''
> -            export SZURUBOORU_SMTP_PASS=$(<${cfg.server.settings.smtp.passFile})
> +            export SZURUBOORU_SMTP_PASS=$(<$CREDENTIALS_DIRECTORY/smtp)
>            ''}
>            install -m0640 ${cfg.server.package.src}/config.yaml.dist ${cfg.dataDir}/config.yaml.dist
>            envsubst -i ${configFile} -o ${cfg.dataDir}/config.yaml
> +          chmod 0640 config.yaml

chmoding it after the fact technically leaves a small window where it is world-readable. Try this:

```suggestion
          install -m0640 ${cfg.server.package.src}/config.yaml.dist ${cfg.dataDir}/config.yaml.dist
          touch ${cfg.dataDir}/config.yaml
          chmod 0640 config.yaml
          envsubst -i ${configFile} -o ${cfg.dataDir}/config.yaml
```

~~I think the `install -m0640` was intended to do this, but what it actualy does is install the example config file as `config.yaml.dist`, which seems pointless and unintended.~~ I see `szuru-admin` actually reads `config.yaml.dist` to get defaults.
