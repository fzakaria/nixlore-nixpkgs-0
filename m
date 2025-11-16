From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.duckdb: fix build
Date: Sun, 16 Nov 2025 21:48:32 +0000
Message-ID: <462370.rc2532263625@nixpkgs.nixlore.dev>
In-Reply-To: <462370.patch.f7c0c9456e2b@nixpkgs.nixlore.dev>
References: <462370@nixpkgs.nixlore.dev> <462370.patch.f7c0c9456e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462370#discussion_r2532263625
X-GitHub-Login: mweinelt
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

Upstream has no `all` optional. Also, tests are missing pytz.

https://github.com/duckdb/duckdb-python/blob/v1.4.2/pyproject.toml#L222-L290
