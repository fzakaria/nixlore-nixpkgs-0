From: "munnik" <munnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql17Packages.timescaledb_toolkit: could not access file "$libdir/timescaledb_toolkit": No such file or directory
Date: Wed, 15 Apr 2026 07:31:39 +0000
Message-ID: <508286.c4250103097@nixpkgs.nixlore.dev>
In-Reply-To: <508286@nixpkgs.nixlore.dev>
References: <508286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508286#issuecomment-4250103097
X-GitHub-Login: munnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply, unfortunatly same result with your query:
```
╰─❯ pgcli -h postgresql-17-gosk -U gosk gosk
Password for gosk:
Using local time zone UTC (server uses GMT)
Use `set time zone <TZ>` to override, or set `use_local_timezone = False` in the config
Server: PostgreSQL 17.9
Version: 4.3.0
Home: http://pgcli.com
gosk@postgresql-17-gosk:gosk> SELECT distinct_count(rollup(logs))
 FROM (
     (SELECT hyperloglog(32, v::text) logs FROM generate_series(1, 100) v)
     UNION ALL
     (SELECT hyperloglog(32, v::text) FROM generate_series(50, 150) v)
 ) hll;
function hyperloglog(integer, text) does not exist
LINE 3:     (SELECT hyperloglog(32, v::text) logs FROM generate_seri...
                    ^
HINT:  No function matches the given name and argument types. You might need to add explicit type casts.
Time: 0.018s
gosk@postgresql-17-gosk:gosk> set search_path = public;
SET
Time: 0.002s
gosk@postgresql-17-gosk:gosk> SELECT distinct_count(rollup(logs))
 FROM (
     (SELECT hyperloglog(32, v::text) logs FROM generate_series(1, 100) v)
     UNION ALL
     (SELECT hyperloglog(32, v::text) FROM generate_series(50, 150) v)
 ) hll;
could not access file "$libdir/timescaledb_toolkit": No such file or directory
Time: 0.010s
gosk@postgresql-17-gosk:gosk> \dx
+---------------------+---------+------------+---------------------------------------------------------------------------------------+
| Name                | Version | Schema     | Description                                                                           |
|---------------------+---------+------------+---------------------------------------------------------------------------------------|
| btree_gist          | 1.7     | events     | support for indexing common datatypes in GiST                                         |
| pg_cron             | 1.6     | pg_catalog | Job scheduler for PostgreSQL                                                          |
| pg_stat_statements  | 1.11    | public     | track planning and execution statistics of all SQL statements executed                |
| plpgsql             | 1.0     | pg_catalog | PL/pgSQL procedural language                                                          |
| plpython3u          | 1.0     | pg_catalog | PL/Python3U untrusted procedural language                                             |
| postgis             | 3.6.1   | postgis    | PostGIS geometry and geography spatial types and functions                            |
| timescaledb         | 2.23.1  | public     | Enables scalable inserts and complex queries for time-series data (Community Edition) |
| timescaledb_toolkit | 1.21.0  | public     | Library of analytical hyperfunctions, time-series pipelining, and other SQL utilities |
| uuid-ossp           | 1.1     | public     | generate universally unique identifiers (UUIDs)                                       |
+---------------------+---------+------------+---------------------------------------------------------------------------------------+
SELECT 9
Time: 0.037s
gosk@postgresql-17-gosk:gosk>
```
