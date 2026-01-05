From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: langchain-community
Date: Mon, 05 Jan 2026 02:14:47 +0000
Message-ID: <476486.c3708713522@nixpkgs.nixlore.dev>
In-Reply-To: <476486@nixpkgs.nixlore.dev>
References: <476486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476486#issuecomment-3708713522
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and failed on nixxpkgs-unstable
```
error: Cannot build '/nix/store/qzkmj0n5svdk89whsilzfxm2a494msjk-python3.13-langchain-community-0.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4a2zbqd51g2rv50j668la8xn62kygafp-python3.13-langchain-community-0.4.1-dist
         /nix/store/8nqhjnihhiwxc5p5j6nra4hagq04phvw-python3.13-langchain-community-0.4.1
```
because of:
```
error: Cannot build '/nix/store/jqq0qflblik09n08jmyykypsxgbwg56y-python3.13-extract-msg-0.55.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0xnlzdd9689nqjd2z70zi9q8mqgq6arv-python3.13-extract-msg-0.55.0
         /nix/store/q5h0mmi0p3vlpqz0sw8z388hy6g3g4mw-python3.13-extract-msg-0.55.0-dist
       Last 25 log lines:
       > adding 'extract_msg/structures/recurrence_pattern.py'
       > adding 'extract_msg/structures/report_tag.py'
       > adding 'extract_msg/structures/system_time.py'
       > adding 'extract_msg/structures/time_zone_definition.py'
       > adding 'extract_msg/structures/time_zone_struct.py'
       > adding 'extract_msg/structures/toc_entry.py'
       > adding 'extract_msg/structures/tz_rule.py'
       > adding 'extract_msg-0.55.0.dist-info/licenses/LICENSE.txt'
       > adding 'extract_msg-0.55.0.dist-info/METADATA'
       > adding 'extract_msg-0.55.0.dist-info/WHEEL'
       > adding 'extract_msg-0.55.0.dist-info/entry_points.txt'
       > adding 'extract_msg-0.55.0.dist-info/top_level.txt'
       > adding 'extract_msg-0.55.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built extract_msg-0.55.0-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/extract_msg-0.55.0...OK
       > Repacking wheel as ./extract_msg-0.55.0-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for extract_msg-0.55.0-py3-none-any.whl
       >   - beautifulsoup4<4.14,>=4.11.1 not satisfied by version 4.14.3
       For full logs, run:
         nix log /nix/store/jqq0qflblik09n08jmyykypsxgbwg56y-python3.13-extract-msg-0.55.0.drv
```
and
```
error: Cannot build '/nix/store/f855hwlcj2dr6djb4z8wpzkqcmpccbjv-python3.13-duckdb-engine-0.17.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mv69zw61wfwkdy1l53ph2ii4h6sg6s65-python3.13-duckdb-engine-0.17.0-dist
         /nix/store/xzdhz5ka6xkirg2akdm9b3pkkj3pml7l-python3.13-duckdb-engine-0.17.0
       Last 25 log lines:
       > FROM pg_catalog.pg_type
       > WHERE pg_catalog.pg_type.oid = pg_catalog.pg_attribute.atttypid) != pg_catalog.pg_attribute.attcollation) THEN (SELECT pg_catalog.pg_collation.collname
       > FROM pg_catalog.pg_collation
       > WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
       > FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum > $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
       > WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_catalog.pg_class.relname IN ($7, $8, $9, $10, $11) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
       > [parameters: (0, 0, 'r', 'p', 'f', 'pg_catalog', 'fake', 'IntervalModel', 'owner', 'table_with_binary', 'tb_notice')]
       > (Background on this error at: https://sqlalche.me/e/20/f405)
       > FAILED duckdb_engine/tests/test_pyarrow.py::test_fetch_arrow - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: Table with name pg_collation does not exist!
       > Did you mean "pg_constraint"?
       >
       > LINE 6: FROM pg_catalog.pg_collation
       >              ^
       > [SQL: SELECT pg_catalog.pg_attribute.attname AS name, pg_catalog.format_type(pg_catalog.pg_attribute.atttypid, pg_catalog.pg_attribute.atttypmod) AS format_type, (SELECT pg_catalog.pg_get_expr(pg_catalog.pg_attrdef.adbin, pg_catalog.pg_attrdef.adrelid) AS pg_get_expr_1
       > FROM pg_catalog.pg_attrdef
       > WHERE pg_catalog.pg_attrdef.adrelid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attrdef.adnum = pg_catalog.pg_attribute.attnum AND pg_catalog.pg_attribute.atthasdef) AS "default", pg_catalog.pg_attribute.attnotnull AS not_null, pg_catalog.pg_class.relname AS table_name, pg_catalog.pg_description.description AS comment, NULL AS generated, NULL AS identity_options, CASE WHEN (pg_catalog.pg_attribute.attcollation != $1 AND (SELECT pg_catalog.pg_type.typcollation
       > FROM pg_catalog.pg_type
       > WHERE pg_catalog.pg_type.oid = pg_catalog.pg_attribute.atttypid) != pg_catalog.pg_attribute.attcollation) THEN (SELECT pg_catalog.pg_collation.collname
       > FROM pg_catalog.pg_collation
       > WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
       > FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum > $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
       > WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5, $6, $7]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $8 AND pg_catalog.pg_class.relname IN ($9) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
       > [parameters: (0, 0, 'r', 'p', 'f', 'v', 'm', 'pg_catalog', 'tbl')]
       > (Background on this error at: https://sqlalche.me/e/20/f405)
       > ===== 7 failed, 29 passed, 35 skipped, 8 deselected, 102 warnings in 9.55s =====
       For full logs, run:
         nix log /nix/store/f855hwlcj2dr6djb4z8wpzkqcmpccbjv-python3.13-duckdb-engine-0.17.0.drv

```
