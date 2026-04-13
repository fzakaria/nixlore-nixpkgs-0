From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 19:35:38 +0000
Message-ID: <509346.rc3075356036@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3074786704@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3074786704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3075356036
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      passwordFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/run/secrets/linkding-db-password";
> +        description = "File containing the PostgreSQL password. When set, its contents are exported as `LD_DB_PASSWORD` at service start.";
> +      };
> +
> +      createLocally = mkOption {

I agree it's a bit over constrained but I think not necessarily: if they are unset, you could conceivably be hoping to run/manage PG yourself on localhost and the default port that linkding uses (e.g. you read the LD docs). I also wouldn't want to use something as subtle as not specifying the host/port to specify the ownership of a database, I think it's not an obvious UX for the user.
