From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosql: fix darwin build
Date: Tue, 13 Jan 2026 13:56:03 +0000
Message-ID: <479669.rc2686540932@nixpkgs.nixlore.dev>
In-Reply-To: <479669.rc2686513795@nixpkgs.nixlore.dev>
References: <479669@nixpkgs.nixlore.dev> <479669.rc2686513795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479669#discussion_r2686540932
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
> @@ -50,6 +51,14 @@ buildPythonPackage rec {
> [...]
>  
> +  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Tests that require port binding fail in darwin sandbox
> +    # port_for.exceptions.PortForException: Can't select a port
> +    "tests/test_pg8000.py"
> +    "tests/test_apsycopg3.py"
> +    "tests/test_psycopg3.py"
> +  ];

Yes, I did. Got different errors though and don't have time to debug:
```bash
python3.13-aiosql> E               subprocess.CalledProcessError: Command '['/nix/store/8dqr0i6k6r2cjfgd2r5jyaihbdicqb9c-postgresql-17.7/bin/pg_ctl', 'initdb', '--pgdata', '/nix/var/nix/b/0jgkimpbw23rfzkg3nfq412r29/pytest-of-_nixbld1/pytest-0/pytest-postgresql-postgresql_proc0/data-26482', '-o', '--username=postgres --auth=trust']' returned non-zero exit status 1.
python3.13-aiosql> /nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/subprocess.py:577: CalledProcessError
```
