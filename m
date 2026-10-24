From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixodbcDrivers.duckdb: 1.5.6.0 -> 2.0.0.0
Date: Sat, 24 Oct 2026 21:19:03 +0000
Message-ID: <576954.r5640071823@nixpkgs.nixlore.dev>
In-Reply-To: <576954@nixpkgs.nixlore.dev>
References: <576954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576954#pullrequestreview-5640071823
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work 🚀 , tested on `x86_linux`. might be worth turning some of these into tests 🤔
```bash
$ nix-build -A unixodbcDrivers.duckdb -o result-odbc
/nix/store/anrmspyq0g0jv6srpziqflgyflgh9a7g-duckdb-odbc-2.0.0.0

$ nix-build -A unixodbcDrivers.duckdb.tests.isql-query
/nix/store/ij0najc6ksy02svvvmgqwz8aybr9p1qb-duckdb-odbc-isql-query
```
```bash
$ DRV=$(readlink -f result-odbc)/lib/libduckdb_odbc.so
$ echo "select version();" | nix-shell -p unixodbc --run "isql -k 'Driver=$DRV;Database=:memory:' -b"
+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| "version"()                                                                                                                                                                                                                                                                                                 |
+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| v2.0.0                                                                                                                                                                                                                                                                                                      |
+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
SQLRowCount returns -1
1 rows fetched
```
```bash
$ nix-shell -p 'python3.withPackages (p: [ p.pyodbc ])' --run "python3 -I -c '
import pyodbc
c = pyodbc.connect(\"Driver=$DRV;Database=:memory:\")
print(\"DBMS_VER:\", c.getinfo(pyodbc.SQL_DBMS_VER))
print(c.execute(\"select 41+1, now(), [1,2,3]\").fetchall())
'"
DBMS_VER: v2.0.0
[(42, datetime.datetime(2026, 10, 24, 17, 18, 40, 719974), '[1, 2, 3]')]
```
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 576954 --no-shell --print-result

================================================================================
PR #576954: unixodbcDrivers.duckdb: 1.5.6.0 -> 2.0.0.0
================================================================================
Author: r-ryantm
Branch: r-ryantm:auto-update/unixodbcDrivers.duckdb -> NixOS:master
State: open

[...]

--------- Report for 'x86_64-linux' ---------
1 package built:
duckdb-odbc

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-576954/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576954`
Commit: `f7d4414f51ec22dae2a207cb6f33574ff857e749`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>duckdb-odbc (unixodbcDrivers.duckdb)</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-576954/nixpkgs
```
Note: this driver bundles the DuckDB 2.0 engine. Database created with DuckDB 2.0 the nixpkgs duckdb command-line tool (1.5.5) until that package is updated to 2.0 (which this PR does). May be worth calling out in breaking changes, not sure on standards

Reviewed-by: 81reap <81reap@users.noreply.github.com>
