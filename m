From: "lanice" <lanice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookorbit: init at 2.8.1, nixos/bookorbit: init module
Date: Sat, 01 Aug 2026 02:56:04 +0000
Message-ID: <531375.rc3694439927@nixpkgs.nixlore.dev>
In-Reply-To: <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev> <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375#discussion_r3694439927
X-GitHub-Login: lanice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
> @@ -0,0 +1,237 @@
> [...]
> +            ${lib.getExe' postgresqlPackage "psql"} -d "bookorbit" -f "${sqlFile}"
> +          ''
> +        ];
> +
> +      bookorbit-migrate = {
> +        description = "BookOrbit database migration";
> +        after = [ "postgresql.service" ];
> +        wants = [ "postgresql.service" ];

I ran into the following issue:
On first activation, `bookorbit-migrate` races `postgresql-setup.service` (which runs `ensureDatabases`/`ensureUsers`): postgres is up, but the `bookorbit` role doesn't exist yet, so the migration fails with a nonexistent-role error.

So for my setup, I added `postgresql-setup.service` here too:
```suggestion
        after = [
          "postgresql.service"
          "postgresql-setup.service"
        ];
        wants = [
          "postgresql.service"
          "postgresql-setup.service"
        ];
```
