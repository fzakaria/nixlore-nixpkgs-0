From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/szurubooru: load secrets with systemd credentials + config permissions
Date: Thu, 04 Dec 2025 03:51:26 +0000
Message-ID: <427525.rc2587370270@nixpkgs.nixlore.dev>
In-Reply-To: <427525.rc2585663715@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev> <427525.rc2585663715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525#discussion_r2587370270
X-GitHub-Login: numinit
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

Concur with this suggestion.
