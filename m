From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: langchain-community
Date: Mon, 05 Jan 2026 02:11:33 +0000
Message-ID: <476486.c3708704531@nixpkgs.nixlore.dev>
In-Reply-To: <476486@nixpkgs.nixlore.dev>
References: <476486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476486#issuecomment-3708704531
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sarahec

It is still failed on master:
```
error: Cannot build '/nix/store/4n1041abv58plrywp8x8689z6cbjkc90-python3.13-langchain-community-0.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f5jp774gddk72blhjrcd1ayz8k9m70b4-python3.13-langchain-community-0.4.1
         /nix/store/nlqi86kn7shjb573x20h7q1cmq4w4p0x-python3.13-langchain-community-0.4.1-dist
       Last 25 log lines:
       > FROM pg_catalog.pg_attrdef
       > WHERE pg_catalog.pg_attrdef.adrelid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attrdef.adnum = pg_catalog.pg_attribute.attnum AND pg_catalog.pg_attribute.atthasdef) AS "default", pg_catalog.pg_attribute.attnotnull AS not_null, pg_catalog.pg_class.relname AS table_name, pg_catalog.pg_description.description AS comment, NULL AS generated, NULL AS identity_options, CASE WHEN (pg_catalog.pg_attribute.attcollation != $1 AND (SELECT pg_catalog.pg_type.typcollation
       > FROM pg_catalog.pg_type
       > WHERE pg_catalog.pg_type.oid = pg_catalog.pg_attribute.atttypid) != pg_catalog.pg_attribute.attcollation) THEN (SELECT pg_catalog.pg_collation.collname
       > FROM pg_catalog.pg_collation
       > WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
       > FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum > $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
       > WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
       > [parameters: (0, 0, 'r', 'p', 'f', 'pg_catalog', 'schema_a', 'user')]
       > (Background on this error at: https://sqlalche.me/e/20/f405)
       > FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (<class 'Warning'>,) were emitted.
       >  Emitted warnings: [].
       > === 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 9.89s ===
       > Failed to multipart ingest runs: Connection error caused failure to POST https://api.smith.langchain.com/runs/multipart in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/multipart (Caused by NameResolutionError("HTTPSConnection(host=\'api.smith.langchain.com\', port=443): Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
       > Content-Length: 223378

```
