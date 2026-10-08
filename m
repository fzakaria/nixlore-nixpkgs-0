From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Thu, 08 Oct 2026 08:56:01 +0000
Message-ID: <516980.rc4216944421@nixpkgs.nixlore.dev>
In-Reply-To: <516980.rc4208906469@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.rc4208906469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r4216944421
X-GitHub-Login: caniko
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

Both PostgreSQL changes have since landed separately: `56149c0fed834e567e1be767e58d4331e268fd0b` guards local setup, and `8f46cede97589b95b654858632bea3367815fbed` adds `database.package` (#549618). The prepared master merge has no PostgreSQL delta and preserves the newer port handling. Publishing that refresh is the next step; the remaining proposal is acceleration plus the ML `/ping` assertion.
