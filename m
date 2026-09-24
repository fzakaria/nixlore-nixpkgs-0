From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlBuildExtension, buildPgrxExtension: enable __structuredAttrs
Date: Thu, 24 Sep 2026 19:34:30 +0000
Message-ID: <566600.c5820872086@nixpkgs.nixlore.dev>
In-Reply-To: <566600@nixpkgs.nixlore.dev>
References: <566600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566600#issuecomment-5820872086
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566600 --tests --package-regex postgresql18Packages\..*`
Commit: `3cd64f8ce9de42d81ce74553a4db2f793511b157`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- postgresql18Packages.pg_squeeze.tests.extension
- postgresql18Packages.wal2json.tests

  ✅ 30 tests built:

- postgresql18Packages.age.tests
- postgresql18Packages.ip4r.tests.extension
- postgresql18Packages.apache_datasketches.tests.extension
- postgresql18Packages.omnigres.tests.extension
- postgresql18Packages.pg-semver.tests.extension
- postgresql18Packages.pg_byteamagic.tests.extension
- postgresql18Packages.pg_duckdb.tests.extension
- postgresql18Packages.pg_repack.tests.version
- postgresql18Packages.pg_repack.tests.extension
- postgresql18Packages.pg_textsearch.tests.extension
- postgresql18Packages.h3-pg.tests.extension
- postgresql18Packages.pgddl.tests.extension
- postgresql18Packages.pg_when.tests.extension
- postgresql18Packages.pgactive.tests.extension
- postgresql18Packages.pglite_fusion.tests.extension
- postgresql18Packages.pgsodium.tests.extension
- postgresql18Packages.pgtap.tests.extension
- postgresql18Packages.pgjwt.tests.extension
- postgresql18Packages.plpgsql_check.tests.extension
- postgresql18Packages.pgvectorscale.tests.extension
- postgresql18Packages.pointcloud.tests.extension
- postgresql18Packages.postgis.tests.extension
- postgresql18Packages.rum.tests.extension
- postgresql18Packages.timescaledb-apache.tests.extension
- postgresql18Packages.timescaledb.tests.extension (postgresql18Packages.timescaledb_toolkit.tests.extension)
- postgresql18Packages.tsja.tests.extension
- postgresql18Packages.vectorchord.tests.extension
- postgresql18Packages.anonymizer.tests
- postgresql18Packages.plr.tests.extension
- postgresql18Packages.pgjwt.tests.pgjwt

  ✅ 66 packages built:

- postgresql18Packages.age
- postgresql18Packages.h3-pg
- postgresql18Packages.apache_datasketches
- postgresql18Packages.ip4r
- postgresql18Packages.jsonb_deep_sum
- postgresql18Packages.anonymizer
- postgresql18Packages.periods
- postgresql18Packages.omnigres
- postgresql18Packages.pg-semver
- postgresql18Packages.pg_background
- postgresql18Packages.hypopg
- postgresql18Packages.pg_byteamagic
- postgresql18Packages.pg_bigm
- postgresql18Packages.pg_csv
- postgresql18Packages.pg_cron
- postgresql18Packages.pg_duckdb
- postgresql18Packages.pg_hint_plan
- postgresql18Packages.pg_ivm
- postgresql18Packages.pg_graphql
- postgresql18Packages.pg_net
- postgresql18Packages.pg_partman
- postgresql18Packages.pg_rational
- postgresql18Packages.pg_relusage
- postgresql18Packages.pg_hll
- postgresql18Packages.pg_repack
- postgresql18Packages.pg_libversion
- postgresql18Packages.pg_roaringbitmap
- postgresql18Packages.pg_safeupdate
- postgresql18Packages.pg_search
- postgresql18Packages.pg_similarity
- postgresql18Packages.pg_squeeze
- postgresql18Packages.pg_textsearch
- postgresql18Packages.pg_tle
- postgresql18Packages.pg_topn
- postgresql18Packages.pg-gvm
- postgresql18Packages.pg_when
- postgresql18Packages.pg_uuidv7
- postgresql18Packages.pgddl
- postgresql18Packages.pgactive
- postgresql18Packages.pglite_fusion
- postgresql18Packages.pgmq
- postgresql18Packages.pgaudit
- postgresql18Packages.pgrouting
- postgresql18Packages.pgsodium
- postgresql18Packages.pgsql-http
- postgresql18Packages.pgjwt
- postgresql18Packages.pgtap
- postgresql18Packages.pgroonga
- postgresql18Packages.pgvector
- postgresql18Packages.pgx_ulid
- postgresql18Packages.plpgsql_check
- postgresql18Packages.pgvectorscale
- postgresql18Packages.pointcloud
- postgresql18Packages.postgis
- postgresql18Packages.repmgr
- postgresql18Packages.rum
- postgresql18Packages.system_stats
- postgresql18Packages.tds_fdw
- postgresql18Packages.temporal_tables
- postgresql18Packages.timescaledb
- postgresql18Packages.timescaledb-apache
- postgresql18Packages.timescaledb_toolkit
- postgresql18Packages.tsja
- postgresql18Packages.vectorchord
- postgresql18Packages.wal2json
- postgresql18Packages.plr

---

postgresql18Packages.pg_squeeze.tests.extension
<pre>CREATE TABLE
INSERT INTO a(i, j) SELECT x, x FROM generate_series(1, 20) AS g(x);
INSERT 0 20
INSERT INTO squeeze.tables (tabschema, tabname, schedule)
VALUES (&#x27;public&#x27;, &#x27;a&#x27;, (&#x27;{30}&#x27;, &#x27;{22}&#x27;, NULL, NULL, &#x27;{3, 5}&#x27;));
INSERT 0 1
SELECT squeeze.squeeze_table(&#x27;public&#x27;, &#x27;a&#x27;, NULL, NULL, NULL);
2026-09-24 19:21:33.324 UTC [57] ERROR:  library &quot;pg_squeeze&quot; may not be used as an output plugin
2026-09-24 19:21:33.324 UTC [57] STATEMENT:  SELECT squeeze.squeeze_table(&#x27;public&#x27;, &#x27;a&#x27;, NULL, NULL, NULL);
psql:/build/test.sql:9: ERROR:  library &quot;pg_squeeze&quot; may not be used as an output plugin
stopping postgresql
waiting for server to shut down....2026-09-24 19:21:33.332 UTC [43] LOG:  received fast shutdown request
2026-09-24 19:21:33.332 UTC [43] LOG:  aborting any active transactions
2026-09-24 19:21:33.336 UTC [43] LOG:  background worker &quot;logical replication launcher&quot; (PID 52) exited with exit code 1
2026-09-24 19:21:33.348 UTC [47] LOG:  shutting down
2026-09-24 19:21:33.352 UTC [47] LOG:  checkpoint starting: shutdown immediate
.2026-09-24 19:21:34.864 UTC [47] LOG:  checkpoint complete: wrote 993 buffers (6.1%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.083 s, sync=1.415 s, total=1.517 s; sync files=336, longest=0.024 s, average=0.005 s; distance=4734 kB, estimate=4734 kB; lsn=0/1C05728, redo lsn=0/1C05728
2026-09-24 19:21:34.889 UTC [43] LOG:  database system is shut down
 done
server stopped</pre>

postgresql18Packages.wal2json.tests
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
machine # [2026-09-24T19:23:07Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-24T19:23:07Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-24T19:23:07Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.52 seconds)</pre>
