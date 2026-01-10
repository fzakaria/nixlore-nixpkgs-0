From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Sat, 10 Jan 2026 17:36:34 +0000
Message-ID: <477892.rc2678844984@nixpkgs.nixlore.dev>
In-Reply-To: <477892.rc2671560324@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev> <477892.rc2671560324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#discussion_r2678844984
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -0,0 +1,107 @@
> [...]
> +  # https://github.com/paradedb/paradedb/tree/v0.21.0/pg_search
> +  cargoPgrxFlags = [
> +    "--package"
> +    "pg_search"
> +  ];
> +
> +  # tests don't pass on darwin and not yet tried on Linux
> +  doCheck = false;

It's trying to write to the Nix store:

```
Error:
   0: failed writing `/nix/var/nix/builds/nix-70499-1771900172/source/pg_search/pg_search.control` to `/nix/store/8dqr0i6k6r2cjfgd2r5jyaihbdicqb9c-postgresql-17.7/share/postgresql/extension/pg_search.control`
   1: Permission denied (os error 13)
```

To my knowledge, this is a pretty standard problem across the pgrx extensions.
