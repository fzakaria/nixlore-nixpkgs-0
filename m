From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Wed, 07 Oct 2026 15:44:54 +0000
Message-ID: <516980.rc4208906469@nixpkgs.nixlore.dev>
In-Reply-To: <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r4208906469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -297,41 +374,43 @@ in
> [...]
> -          "pg_trgm"
> -          "vector"
> -          "vchord"
> -        ];
> -        sqlFile = pkgs.writeText "immich-pgvectors-setup.sql" ''
> -          -- save previous version of vectorchord to trigger reindex on update
> -          SELECT COALESCE(installed_version, ''') AS vchord_version_before FROM pg_available_extensions WHERE name = 'vchord' \gset
> +    systemd.services.postgresql-setup = mkIf cfg.database.enable {

If we move this simple change to another PR, I would already merge it and keep this on topic for acceleration.
