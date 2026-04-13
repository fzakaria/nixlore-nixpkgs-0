From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 17:42:58 +0000
Message-ID: <509346.rc3074777211@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3074777211
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      }
> +      // optionalAttrs (cfg.contextPath != "") {
> +        LD_CONTEXT_PATH = cfg.contextPath;
> +      }
> +      // optionalAttrs usePostgres {
> +        LD_DB_ENGINE = "postgres";
> +        LD_DB_HOST = if cfg.database.createLocally then "" else cfg.database.host;
> +        LD_DB_PORT = toString cfg.database.port;

Should this also be behind `if cfg.database.createLocally`?
