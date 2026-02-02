From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Mon, 02 Feb 2026 07:41:10 +0000
Message-ID: <478011.rc2752977029@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2752977029
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,463 @@
> [...]
> +  pkg = cfg.package;
> +
> +  mysqlLocal = cfg.database.createLocally && cfg.database.dbtype == "mysql";
> +  pgsqlLocal = cfg.database.createLocally && cfg.database.dbtype == "postgresql";
> +
> +  dbPass = {
> +    arg = "INVENTREE_DB_PASSWORD";
> +    value =

Do we really want to set the password to an empty string by default?
What is the result of it? Is it equivalent to no password set?
Would it be better to just not export the variable at all in case no passwordFile is not set?
