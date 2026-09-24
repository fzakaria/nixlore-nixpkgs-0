From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlBuildExtension, buildPgrxExtension: enable __structuredAttrs
Date: Thu, 24 Sep 2026 20:05:04 +0000
Message-ID: <566600.c5821371311@nixpkgs.nixlore.dev>
In-Reply-To: <566600@nixpkgs.nixlore.dev>
References: <566600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566600#issuecomment-5821371311
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566600 --tests --package-regex postgresql17Packages\..*`
Commit: `3cd64f8ce9de42d81ce74553a4db2f793511b157`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- postgresql17Packages.pg_squeeze.tests.extension
- postgresql17Packages.wal2json.tests

  ✅ 32 tests built:

- postgresql17Packages.apache_datasketches.tests.extension
- postgresql17Packages.age.tests
- postgresql17Packages.ip4r.tests.extension
- postgresql17Packages.citus.tests.extension
- postgresql17Packages.lantern.tests.extension
- postgresql17Packages.pg-semver.tests.extension
- postgresql17Packages.pg_byteamagic.tests.extension
- postgresql17Packages.omnigres.tests.extension
- postgresql17Packages.pg_duckdb.tests.extension
- postgresql17Packages.pg_repack.tests.version
- postgresql17Packages.pg_repack.tests.extension
- postgresql17Packages.pg_textsearch.tests.extension
- postgresql17Packages.pg_when.tests.extension
- postgresql17Packages.pgactive.tests.extension
- postgresql17Packages.pgddl.tests.extension
- postgresql17Packages.pglite_fusion.tests.extension
- postgresql17Packages.pgjwt.tests.extension
- postgresql17Packages.pgsodium.tests.extension
- postgresql17Packages.pgtap.tests.extension
- postgresql17Packages.pgvectorscale.tests.extension
- postgresql17Packages.plpgsql_check.tests.extension
- postgresql17Packages.h3-pg.tests.extension
- postgresql17Packages.pointcloud.tests.extension
- postgresql17Packages.rum.tests.extension
- postgresql17Packages.postgis.tests.extension
- postgresql17Packages.timescaledb-apache.tests.extension
- postgresql17Packages.timescaledb.tests.extension (postgresql17Packages.timescaledb_toolkit.tests.extension)
- postgresql17Packages.tsja.tests.extension
- postgresql17Packages.vectorchord.tests.extension
- postgresql17Packages.plr.tests.extension
- postgresql17Packages.pgjwt.tests.pgjwt
- postgresql17Packages.anonymizer.tests

  ✅ 70 packages built:

- postgresql17Packages.apache_datasketches
- postgresql17Packages.citus
- postgresql17Packages.age
- postgresql17Packages.hypopg
- postgresql17Packages.ip4r
- postgresql17Packages.jsonb_deep_sum
- postgresql17Packages.lantern
- postgresql17Packages.h3-pg
- postgresql17Packages.anonymizer
- postgresql17Packages.periods
- postgresql17Packages.pg-semver
- postgresql17Packages.pg_auto_failover
- postgresql17Packages.pg_background
- postgresql17Packages.pg_bigm
- postgresql17Packages.pg_byteamagic
- postgresql17Packages.omnigres
- postgresql17Packages.pg_cron
- postgresql17Packages.pg_csv
- postgresql17Packages.pg_duckdb
- postgresql17Packages.pg_graphql
- postgresql17Packages.pg_hint_plan
- postgresql17Packages.pg_libversion
- postgresql17Packages.pg_net
- postgresql17Packages.pg_partman
- postgresql17Packages.pg_rational
- postgresql17Packages.pg_ivm
- postgresql17Packages.pg_relusage
- postgresql17Packages.pg_repack
- postgresql17Packages.pg_roaringbitmap
- postgresql17Packages.pg_safeupdate
- postgresql17Packages.pg_hll
- postgresql17Packages.pg_similarity
- postgresql17Packages.pg_search
- postgresql17Packages.pg_squeeze
- postgresql17Packages.pg_textsearch
- postgresql17Packages.pg_tle
- postgresql17Packages.pg_topn
- postgresql17Packages.pg_uuidv7
- postgresql17Packages.pg_when
- postgresql17Packages.pgactive
- postgresql17Packages.pgddl
- postgresql17Packages.pgjwt
- postgresql17Packages.pgaudit
- postgresql17Packages.pglite_fusion
- postgresql17Packages.pgmq
- postgresql17Packages.pgrouting
- postgresql17Packages.pgsodium
- postgresql17Packages.pgsql-http
- postgresql17Packages.pgtap
- postgresql17Packages.pgvector
- postgresql17Packages.pgvectorscale
- postgresql17Packages.pgx_ulid
- postgresql17Packages.pgroonga
- postgresql17Packages.plpgsql_check
- postgresql17Packages.pg-gvm
- postgresql17Packages.pointcloud
- postgresql17Packages.postgis
- postgresql17Packages.repmgr
- postgresql17Packages.rum
- postgresql17Packages.plr
- postgresql17Packages.sqlite_fdw
- postgresql17Packages.system_stats
- postgresql17Packages.tds_fdw
- postgresql17Packages.timescaledb-apache
- postgresql17Packages.timescaledb
- postgresql17Packages.temporal_tables
- postgresql17Packages.timescaledb_toolkit
- postgresql17Packages.tsja
- postgresql17Packages.vectorchord
- postgresql17Packages.wal2json

---

postgresql17Packages.pg_squeeze.tests.extension
<pre>CREATE TABLE
INSERT INTO a(i, j) SELECT x, x FROM generate_series(1, 20) AS g(x);
INSERT 0 20
INSERT INTO squeeze.tables (tabschema, tabname, schedule)
VALUES (&#x27;public&#x27;, &#x27;a&#x27;, (&#x27;{30}&#x27;, &#x27;{22}&#x27;, NULL, NULL, &#x27;{3, 5}&#x27;));
INSERT 0 1
SELECT squeeze.squeeze_table(&#x27;public&#x27;, &#x27;a&#x27;, NULL, NULL, NULL);
2026-09-24 19:49:22.128 UTC [54] ERROR:  library &quot;pg_squeeze&quot; may not be used as an output plugin
2026-09-24 19:49:22.128 UTC [54] STATEMENT:  SELECT squeeze.squeeze_table(&#x27;public&#x27;, &#x27;a&#x27;, NULL, NULL, NULL);
psql:/build/test.sql:9: ERROR:  library &quot;pg_squeeze&quot; may not be used as an output plugin
stopping postgresql
waiting for server to shut down....2026-09-24 19:49:22.141 UTC [43] LOG:  received fast shutdown request
2026-09-24 19:49:22.145 UTC [43] LOG:  aborting any active transactions
2026-09-24 19:49:22.160 UTC [43] LOG:  background worker &quot;logical replication launcher&quot; (PID 49) exited with exit code 1
2026-09-24 19:49:22.232 UTC [44] LOG:  shutting down
2026-09-24 19:49:22.238 UTC [44] LOG:  checkpoint starting: shutdown immediate
.2026-09-24 19:49:24.080 UTC [44] LOG:  checkpoint complete: wrote 976 buffers (6.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.283 s, sync=1.508 s, total=1.849 s; sync files=334, longest=0.025 s, average=0.005 s; distance=4608 kB, estimate=4608 kB; lsn=0/1973670, redo lsn=0/1973670
2026-09-24 19:49:24.130 UTC [43] LOG:  database system is shut down
 done
server stopped</pre>

postgresql17Packages.wal2json.tests
<pre>&lt; 			&quot;columnnames&quot;: [&quot;a&quot;, &quot;b&quot;, &quot;c&quot;],
&lt; 			&quot;columntypes&quot;: [&quot;integer&quot;, &quot;numeric(5,2)&quot;, &quot;text&quot;],
&lt; 			&quot;columnvalues&quot;: [1, 2.34, &quot;Tapir&quot;]
&lt; 		}
&lt; 	]
&lt; }
&lt; stop

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `diff /nix/store/6xszqwg1cic7kzj78lk79p1a3sjlbp93-example2.out /tmp/example2.out` failed (exit code 1)
cleanup
kill QemuMachine (pid 47)
machine # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
machine # [2026-09-24T19:51:44Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-24T19:51:44Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-24T19:51:44Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 1.45 seconds)</pre>
