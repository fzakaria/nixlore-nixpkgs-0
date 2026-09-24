From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlBuildExtension, buildPgrxExtension: enable __structuredAttrs
Date: Thu, 24 Sep 2026 20:43:39 +0000
Message-ID: <566600.c5821932853@nixpkgs.nixlore.dev>
In-Reply-To: <566600@nixpkgs.nixlore.dev>
References: <566600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566600#issuecomment-5821932853
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566600 --tests --package-regex postgresql16Packages\..*`
Commit: `3cd64f8ce9de42d81ce74553a4db2f793511b157`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- postgresql16Packages.pg_squeeze.tests.extension
- postgresql16Packages.wal2json.tests

  ✅ 31 tests built:

- postgresql16Packages.citus.tests.extension
- postgresql16Packages.age.tests
- postgresql16Packages.lantern.tests.extension
- postgresql16Packages.apache_datasketches.tests.extension
- postgresql16Packages.ip4r.tests.extension
- postgresql16Packages.pg-semver.tests.extension
- postgresql16Packages.omnigres.tests.extension
- postgresql16Packages.pg_byteamagic.tests.extension
- postgresql16Packages.pg_duckdb.tests.extension
- postgresql16Packages.pg_repack.tests.version
- postgresql16Packages.pg_repack.tests.extension
- postgresql16Packages.pg_when.tests.extension
- postgresql16Packages.pgactive.tests.extension
- postgresql16Packages.pgddl.tests.extension
- postgresql16Packages.pgjwt.tests.extension
- postgresql16Packages.pglite_fusion.tests.extension
- postgresql16Packages.h3-pg.tests.extension
- postgresql16Packages.pgtap.tests.extension
- postgresql16Packages.pgsodium.tests.extension
- postgresql16Packages.pgvectorscale.tests.extension
- postgresql16Packages.pointcloud.tests.extension
- postgresql16Packages.postgis.tests.extension
- postgresql16Packages.plpgsql_check.tests.extension
- postgresql16Packages.rum.tests.extension
- postgresql16Packages.timescaledb-apache.tests.extension
- postgresql16Packages.timescaledb.tests.extension (postgresql16Packages.timescaledb_toolkit.tests.extension)
- postgresql16Packages.tsja.tests.extension
- postgresql16Packages.vectorchord.tests.extension
- postgresql16Packages.plr.tests.extension
- postgresql16Packages.anonymizer.tests
- postgresql16Packages.pgjwt.tests.pgjwt

  ✅ 69 packages built:

- postgresql16Packages.age
- postgresql16Packages.citus
- postgresql16Packages.h3-pg
- postgresql16Packages.hypopg
- postgresql16Packages.anonymizer
- postgresql16Packages.apache_datasketches
- postgresql16Packages.ip4r
- postgresql16Packages.lantern
- postgresql16Packages.jsonb_deep_sum
- postgresql16Packages.periods
- postgresql16Packages.pg-semver
- postgresql16Packages.pg_auto_failover
- postgresql16Packages.omnigres
- postgresql16Packages.pg_bigm
- postgresql16Packages.pg_byteamagic
- postgresql16Packages.pg_cron
- postgresql16Packages.pg_csv
- postgresql16Packages.pg_background
- postgresql16Packages.pg_graphql
- postgresql16Packages.pg_duckdb
- postgresql16Packages.pg_hll
- postgresql16Packages.pg_ivm
- postgresql16Packages.pg_libversion
- postgresql16Packages.pg_net
- postgresql16Packages.pg_hint_plan
- postgresql16Packages.pg_rational
- postgresql16Packages.pg_relusage
- postgresql16Packages.pg_repack
- postgresql16Packages.pg_safeupdate
- postgresql16Packages.pg_search
- postgresql16Packages.pg_partman
- postgresql16Packages.pg_squeeze
- postgresql16Packages.pg_roaringbitmap
- postgresql16Packages.pg_tle
- postgresql16Packages.pg_topn
- postgresql16Packages.pg_uuidv7
- postgresql16Packages.pg_similarity
- postgresql16Packages.pg_when
- postgresql16Packages.pgactive
- postgresql16Packages.pgddl
- postgresql16Packages.pgaudit
- postgresql16Packages.pgjwt
- postgresql16Packages.pgmq
- postgresql16Packages.pglite_fusion
- postgresql16Packages.pgroonga
- postgresql16Packages.pgrouting
- postgresql16Packages.pg-gvm
- postgresql16Packages.pgsql-http
- postgresql16Packages.pgtap
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgvector
- postgresql16Packages.pgx_ulid
- postgresql16Packages.pgsodium
- postgresql16Packages.plpgsql_check
- postgresql16Packages.pointcloud
- postgresql16Packages.postgis
- postgresql16Packages.repmgr
- postgresql16Packages.rum
- postgresql16Packages.sqlite_fdw
- postgresql16Packages.system_stats
- postgresql16Packages.tds_fdw
- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresql16Packages.timescaledb_toolkit
- postgresql16Packages.tsja
- postgresql16Packages.temporal_tables
- postgresql16Packages.vectorchord
- postgresql16Packages.wal2json
- postgresql16Packages.plr

---

postgresql16Packages.pg_squeeze.tests.extension
<pre>CREATE TABLE
INSERT INTO a(i, j) SELECT x, x FROM generate_series(1, 20) AS g(x);
INSERT 0 20
INSERT INTO squeeze.tables (tabschema, tabname, schedule)
VALUES (&#x27;public&#x27;, &#x27;a&#x27;, (&#x27;{30}&#x27;, &#x27;{22}&#x27;, NULL, NULL, &#x27;{3, 5}&#x27;));
INSERT 0 1
SELECT squeeze.squeeze_table(&#x27;public&#x27;, &#x27;a&#x27;, NULL, NULL, NULL);
2026-09-24 20:28:43.527 UTC [54] ERROR:  library &quot;pg_squeeze&quot; may not be used as an output plugin
2026-09-24 20:28:43.527 UTC [54] STATEMENT:  SELECT squeeze.squeeze_table(&#x27;public&#x27;, &#x27;a&#x27;, NULL, NULL, NULL);
psql:/build/test.sql:9: ERROR:  library &quot;pg_squeeze&quot; may not be used as an output plugin
stopping postgresql
waiting for server to shut down....2026-09-24 20:28:43.531 UTC [43] LOG:  received fast shutdown request
2026-09-24 20:28:43.538 UTC [43] LOG:  aborting any active transactions
2026-09-24 20:28:43.542 UTC [43] LOG:  background worker &quot;logical replication launcher&quot; (PID 49) exited with exit code 1
2026-09-24 20:28:43.555 UTC [44] LOG:  shutting down
2026-09-24 20:28:43.565 UTC [44] LOG:  checkpoint starting: shutdown immediate
.2026-09-24 20:28:45.160 UTC [44] LOG:  checkpoint complete: wrote 978 buffers (6.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.067 s, sync=1.505 s, total=1.605 s; sync files=334, longest=0.059 s, average=0.005 s; distance=4616 kB, estimate=4616 kB; lsn=0/1978A08, redo lsn=0/1978A08
2026-09-24 20:28:45.171 UTC [43] LOG:  database system is shut down
 done
server stopped</pre>

postgresql16Packages.wal2json.tests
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
machine # [2026-09-24T20:30:52Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-24T20:30:52Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-09-24T20:30:52Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 1.17 seconds)</pre>
