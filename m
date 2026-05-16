From: "kinkou" <kinkou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 16:32:31 +0000
Message-ID: <520706.rc3253121785@nixpkgs.nixlore.dev>
In-Reply-To: <520706.rc3252432688@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.rc3252432688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3253121785
X-GitHub-Login: kinkou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +    repo = "duckdb-httpfs";
> +    rev = "9c7d34977b10346d0b4cbbde5df807d1dab0b2bf";
> +    fetchSubmodules = true;
> +    hash = "sha256-/gR99nrks2nRmfk1ypZCSAKpok1DGizXgNz0u5Bw3Jk=";
> +  };
> +
> +  # cmake and ninja are excluded to avoid running their hooks automatically.
> +  # Instead just make them discoverable by putting to PATH

If these hooks are not disabled, building fails. I have simplified the derivation, leaving only the "dontUse…" attributes and moving the code around, and updated the comment to make it clearer why we need to do it like this.
