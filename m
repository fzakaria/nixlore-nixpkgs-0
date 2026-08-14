From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Fri, 14 Aug 2026 13:43:06 +0000
Message-ID: <548837.rc3784174528@nixpkgs.nixlore.dev>
In-Reply-To: <548837.rc3781878974@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.rc3781878974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3784174528
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,255 @@
> [...]
> +
> +  cfg = config.services.sstorytime;
> +  localDB = cfg.database.createLocally;
> +  dbName = "sstoryline";
> +  configPath = "/etc/sstorytime";
> +  stateDir = "/var/lib/sstorytime";
> +
> +  defaultDatabaseUri = "postgresql://${dbName}@/${dbName}?host=/run/postgresql";

I did an assert for that

User can enable the database creation: POSTGRESQL_URI gets pre-setted
User can override POSTGRESQL_URI
User can use environmentFile, which can come from SOPS

and a assert checks for that
