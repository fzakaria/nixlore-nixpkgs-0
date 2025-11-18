From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.duckdb: fix build
Date: Tue, 18 Nov 2025 02:07:22 +0000
Message-ID: <462370.rc2536068518@nixpkgs.nixlore.dev>
In-Reply-To: <462370.rc2532263625@nixpkgs.nixlore.dev>
References: <462370@nixpkgs.nixlore.dev> <462370.rc2532263625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462370#discussion_r2536068518
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -79,12 +79,8 @@ buildPythonPackage rec {
> [...]
> -    ++ lib.optionals (pythonOlder "3.14") [
> -      # https://github.com/duckdb/duckdb-python/blob/0ee500cfa35fc07bf81ed02e8ab6984ea1f665fd/pyproject.toml#L49-L51
> -      # adbc_driver_manager noted for migration to duckdb C source
>        pandas
> -      pyarrow
> +      pyarrow # included unconditionally, as it is needed on Python 3.14 too
>      ];
>    };

Upstream has an `all` optional: see line 46 at your link.

I've updated to use pytz. Odd that it didn't error without pytz -- perhaps it's in another dep's closure?

Anyways, at HEAD 6e0f55c17bc5a4e134e534fbd1890f40511a5dbb, python314Packages.{duckdb,duckdb-engine,sqlglot} all build and have unit tests pass on x86_64-linux.
