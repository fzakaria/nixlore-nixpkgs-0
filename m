From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Thu, 08 Jan 2026 09:20:31 +0000
Message-ID: <477892.rc2671565721@nixpkgs.nixlore.dev>
In-Reply-To: <477892.patch.42d451bd1fc0@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev> <477892.patch.42d451bd1fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#discussion_r2671565721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -0,0 +1,107 @@
> [...]
> +  nix-update-script,
> +  postgresql,
> +}:
> +
> +let
> +  # corresponds to the version of pgrx* packages in the workspace Cargo.lock:
> +  # https://github.com/paradedb/paradedb/blob/v0.21.0/Cargo.toml#L36-L37
> +  cargoPgrxPkg = cargo-pgrx_0_16_1;

nit: Do we need the indirection of `cargoPgrxPkg`? It's only used once, you could just inline `cargo-pgrx = cargo-pgrx_0_16_1;` with the above comment.
