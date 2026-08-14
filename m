From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Fri, 14 Aug 2026 07:30:30 +0000
Message-ID: <548837.rc3781910477@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3781910477
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,255 @@
> [...]
> +  localDB = cfg.database.createLocally;
> +  dbName = "sstoryline";
> +  configPath = "/etc/sstorytime";
> +  stateDir = "/var/lib/sstorytime";
> +
> +  defaultDatabaseUri = "postgresql://${dbName}@/${dbName}?host=/run/postgresql";
> +
> +  serviceEnvironment = lib.mapAttrs (_: toString) (lib.filterAttrs (_: v: v != null) cfg.settings);

Suggestion for better readability:

```suggestion
  serviceEnvironment = lib.pipe cfg.settings [
    (lib.filterAttrs (_: v: v != null))
    (lib.mapAttrs (_: toString))
  ];
```

This said, what's the point of `toString` when `settings` is a freeform of null or string and we're filtering out null?

```nix
      type = types.submodule {
        freeformType = types.attrsOf (types.nullOr types.str);
      };
```
