From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql17Packages.timescaledb_toolkit: could not access file "$libdir/timescaledb_toolkit": No such file or directory
Date: Mon, 13 Apr 2026 23:13:16 +0000
Message-ID: <508286.c4240200508@nixpkgs.nixlore.dev>
In-Reply-To: <508286@nixpkgs.nixlore.dev>
References: <508286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508286#issuecomment-4240200508
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this with a basic config and test on nixos-25.11 (7e495b747b51f95ae15e74377c5ce1fe69c1765f). Any chance you could provide the query that's failing for you?

```nix
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_17;
    extensions =
      ps: with ps; [
        timescaledb
        timescaledb_toolkit
      ];
    ensureDatabases = [ "mydatabase" ];
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser  auth-method
      local all       all     trust
    '';
    settings = {
      shared_preload_libraries = "timescaledb";
    };
  };
```

```
[root@nixos:~] # psql -U postgres
psql (17.9)
Type "help" for help.
postgres=# CREATE EXTENSION IF NOT EXISTS timescaledb;
CREATE EXTENSION
postgres=# CREATE EXTENSION IF NOT EXISTS timescaledb_toolkit;
CREATE EXTENSION
postgres=# SELECT distinct_count(rollup(logs))
FROM (
    (SELECT hyperloglog(32, v::text) logs FROM generate_series(1, 100) v)
    UNION ALL
    (SELECT hyperloglog(32, v::text) FROM generate_series(50, 150) v)
) hll;
 distinct_count 
----------------
            153
(1 row)

postgres=# \dx
                                                    List of installed extensions
        Name         | Version |   Schema   |                                      Description                                      
---------------------+---------+------------+---------------------------------------------------------------------------------------
 plpgsql             | 1.0     | pg_catalog | PL/pgSQL procedural language
 timescaledb         | 2.23.1  | public     | Enables scalable inserts and complex queries for time-series data (Community Edition)
 timescaledb_toolkit | 1.21.0  | public     | Library of analytical hyperfunctions, time-series pipelining, and other SQL utilities
(3 rows)
```
