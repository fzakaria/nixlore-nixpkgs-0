From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sun, 26 Jul 2026 17:07:07 +0000
Message-ID: <535595.rc3652992276@nixpkgs.nixlore.dev>
In-Reply-To: <535595.rc3650133246@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.rc3650133246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3652992276
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +  blobCache = if cfg.enableRedisCache then "redis" else "inmemory";
> +
> +  enableDatabase = cfg.settings.database.enabled == true || cfg.settings.database.enabled == "prefer";
> +  # We only want to create a database if we're actually going to connect to it.
> +  databaseActuallyCreateLocally = cfg.databaseCreateLocally && cfg.settings.database.host == "";
> +  enableDatabaseLocally = enableDatabase && cfg.settings.database.host == "";
> +  configFile = jsonFmt.generate "gitlab-container-registry-config.json" cfg.settings;
> +in

I honestly don't like the inherit style. It confuses me quite a lot. Also see the general note: Most of the new module is copied from an existing module, I don't want to refactor this now.
