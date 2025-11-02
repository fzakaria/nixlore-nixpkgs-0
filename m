From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Sun, 02 Nov 2025 16:55:04 +0000
Message-ID: <457151.rc2484905281@nixpkgs.nixlore.dev>
In-Reply-To: <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev> <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#discussion_r2484905281
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbt-duckdb/package.nix b/pkgs/by-name/db/dbt-duckdb/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-zuSOM5Vfr89aVGDcVQtK1Y4c3hRcL8pRscnvpeP6jbU=";
> +  };
> +
> +  build-system = [
> +    python3Packages.setuptools
> +    python3Packages.wheel
> +  ];
> +

and for the [deps](https://github.com/duckdb/dbt-duckdb/blob/31ddf55161b40960dbc5e85e5a1747a72712a1e7/setup.cfg#L31)
```suggestion
  dependencies = with python3Packages; [
    dbt-common
    dbt-adapters
    duckdb
    dbt-core
  ];
```
