From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Fri, 14 Aug 2026 07:24:32 +0000
Message-ID: <548837.rc3781878974@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3781878974
X-GitHub-Login: eljamm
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

Since we're defining a `database` option, might as well make these configurable through that as well. Else, the service wouldn't work when `database.createLocally` is false.

Alternatively, if we want to keep things simple, we can assert that `settings.POSTGRESQL_URI` is set if `database.createLocally` is false.
