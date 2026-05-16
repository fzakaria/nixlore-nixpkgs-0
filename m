From: "kinkou" <kinkou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 13:48:54 +0000
Message-ID: <520706.rc3252886380@nixpkgs.nixlore.dev>
In-Reply-To: <520706.rc3252427793@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.rc3252427793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3252886380
X-GitHub-Login: kinkou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +}:
> +
> +postgresqlBuildExtension (finalAttrs: {
> +  pname = "pg_duckdb";
> +  version = "1.1.1";
> +  duckdbVersion = "1.4.3";
> +
> +  # pg_duckdb's build script requires submodules and .git folder

Good catch. `.git` is actually not needed, this comment is a leftover. I will remove it.

`pg_duckdb` and `duckdb` build scripts are actively using git commands to set versions, and I was working on circumventing that.
