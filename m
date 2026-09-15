From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Tue, 15 Sep 2026 17:56:37 +0000
Message-ID: <544604.rc4018635844@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4018635844
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hindsight-api.nix b/nixos/modules/services/misc/hindsight-api.nix
> @@ -0,0 +1,226 @@
> [...]
> +        sqlFile = pkgs.writeText "hindsight-pgvector.sql" ''
> +          ALTER DATABASE "${cfg.database.name}" OWNER TO "hindsight-api";
> +          CREATE EXTENSION IF NOT EXISTS vector;
> +        '';
> +      in
> +      mkIf cfg.database.createLocally [
> +        ''${lib.getExe' config.services.postgresql.package "psql"} -d "${cfg.database.name}" -f "${sqlFile}"''
> +      ];

I think this goes away if you properly use the postgresql options. If not, database setup should be done in the hindsight-api service in ExecStartPre, or a dedicated systemd unit depended on.
