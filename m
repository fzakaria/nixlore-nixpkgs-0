From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: langchain-community
Date: Sat, 03 Jan 2026 03:15:53 +0000
Message-ID: <476486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476486
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- nixpkgs/master

### Steps to reproduce

Build langchain-community
Test failed while trying to access external URL

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/lzmj7y7mzqcrni6hi35ayx5l39w5jryj-python3.13-langchain-community-0.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5y0knqwpb05abncsl8rph4z29nabs8f4-python3.13-langchain-community-0.4.1-dist
         /nix/store/hyk0ikan12pvmcqxcidwn7ha1f2fisbk-python3.13-langchain-community-0.4.1
       Last 25 log lines:
       > FROM pg_catalog.pg_collation
       > WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
       > FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum > $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
       > WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
       > [parameters: (0, 0, 'r', 'p', 'f', 'pg_catalog', 'schema_a', 'user')]
       > (Background on this error at: https://sqlalche.me/e/20/f405)
       > FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (<class 'Warning'>,) were emitted.
       >  Emitted warnings: [].
       > === 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 9.61s ===
       > Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("HTTPSConnection(host=\'api.smith.langchain.com\', port=443): Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
```
### Additional context

error: Cannot build '/nix/store/lzmj7y7mzqcrni6hi35ayx5l39w5jryj-python3.13-langchain-community-0.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5y0knqwpb05abncsl8rph4z29nabs8f4-python3.13-langchain-community-0.4.1-dist
         /nix/store/hyk0ikan12pvmcqxcidwn7ha1f2fisbk-python3.13-langchain-community-0.4.1
       Last 25 log lines:
       > FROM pg_catalog.pg_collation
       > WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
       > FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum > $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
       > WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
       > [parameters: (0, 0, 'r', 'p', 'f', 'pg_catalog', 'schema_a', 'user')]
       > (Background on this error at: https://sqlalche.me/e/20/f405)
       > FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (<class 'Warning'>,) were emitted.
       >  Emitted warnings: [].
       > === 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 9.61s ===
       > Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("HTTPSConnection(host=\'api.smith.langchain.com\', port=443): Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
       > Content-Length: 179482
       > API Key: foooo
       > post: trace=019b81c9-03db-7f92-a1b1-ac87ef6e3375,id=019b81c9-03db-7f92-a1b1-ac87ef6e3375; trace=019b81c9-03db-7f92-a1b1-ac87ef6e3375,id=019b81c9-03de-73f2-b8af-724128ae60dd; trace=019b81c9-03db-7f92-a1b1-ac87ef6e3375,id=019b81c9-03df-7371-97c6-c0824f2bd4aa; trace=019b81c9-03db-7f92-a1b1-ac87ef6e3375,id=019b81c9-03df-7371-97c6-c096cf4713b5; trace=019b81c9-03db-7f92-a1b1-ac87ef6e3375,id=019b81c9-03df-7371-97c6-c0acd8b3904c; trace=019b81c9-03e0-7601-8dcd-cb5530774461,id=019b81c9-03e0-7601-8dcd-cb5530774461; trace=019b81c9-03e0-7601-8dcd-cb5530774461,id=019b81c9-03e0-7601-8dcd-cb6f512cb443; trace=019b81c9-03e0-7601-8dcd-cb5530774461,id=019b81c9-03e0-7601-8dcd-cb7e18ff0703; trace=019b81c9-03e0-7601-8dcd-cb5530774461,id=019b81c9-03e1-7f93-847d-48a0e43d0a33; trace=019b81c9-03e0-7601-8dcd-cb5530774461,id=019b81c9-03e1-7f93-847d-48b5b38e9542; trace=019b81c9-03e2-7db0-ba00-fe54bc146eb9,id=019b81c9-03e2-7db0-ba00-fe54bc146eb9; trace=019b81c9-03e2-7db0-ba00-fe54bc146eb9,id=019b81c9-03e2-7db0-ba00-fe63edfdd776; trace=019b81c9-03e2-7db0-ba00-fe54bc146eb9,id=019b81c9-03e2-7db0-ba00-fe7448b72cc2; trace=019b81c9-03ea-7f52-b187-98a4894d24c0,id=019b81c9-03ea-7f52-b187-98a4894d24c0; trace=019b81c9-03ea-7f52-b187-98a4894d24c0,id=019b81c9-03ea-7f52-b187-98be020df87b; trace=019b81c9-03ea-7f52-b187-98a4894d24c0,id=019b81c9-03ea-7f52-b187-98c4f5c81f75; trace=019b81c9-03eb-7b41-b40a-8635cd6fa553,id=019b81c9-03eb-7b41-b40a-8635cd6fa553; trace=019b81c9-03eb-7b41-b40a-8635cd6fa553,id=019b81c9-03eb-7b41-b40a-86401ba4142d; trace=019b81c9-03ec-7f32-b751-26fc00b967d3,id=019b81c9-03ec-7f32-b751-26fc00b967d3; trace=019b81c9-03ec-7f32-b751-26fc00b967d3,id=019b81c9-03ec-7f32-b751-270b4cf240a4; trace=019b81c9-03ec-7f32-b751-26fc00b967d3,id=019b81c9-03ec-7f32-b751-2713ef93db7f; trace=019b81c9-03ed-7161-a660-b6e10b8288f5,id=019b81c9-03ed-7161-a660-b6e10b8288f5; trace=019b81c9-03ed-7161-a660-b6e10b8288f5,id=019b81c9-03ed-7161-a660-b6fdecab1a83; trace=019b81c9-0402-7420-8547-adda8e399b6a,id=019b81c9-0402-7420-8547-adda8e399b6a; trace=019b81c9-0403-7792-94cf-5174f52a08c9,id=019b81c9-0403-7792-94cf-5174f52a08c9; trace=019b81c9-0403-7792-94cf-5174f52a08c9,id=019b81c9-0404-7ee3-a502-2b92dd99ed28; trace=019b81c9-0404-7ee3-a502-2ba5b946ce0a,id=019b81c9-0404-7ee3-a502-2ba5b946ce0a; trace=019b81c9-0404-7ee3-a502-2ba5b946ce0a,id=019b81c9-0404-7ee3-a502-2bba721d0779; trace=019b81c9-0406-7343-b18d-6cb503d8f71f,id=019b81c9-0406-7343-b18d-6cb503d8f71f; trace=019b81c9-0406-7343-b18d-6cb503d8f71f,id=019b81c9-0406-7343-b18d-6cc21262febd; trace=019b81c9-0408-7831-af4d-f50bab574b73,id=019b81c9-0408-7831-af4d-f50bab574b73; trace=019b81c9-0408-7831-af4d-f50bab574b73,id=019b81c9-0408-7831-af4d-f51c8c6fff34; trace=019b81c9-040a-7a90-99ed-d3fbe68a411a,id=019b81c9-040a-7a90-99ed-d3fbe68a411a; trace=019b81c9-040a-7a90-99ed-d3fbe68a411a,id=019b81c9-040a-7a90-99ed-d40a1a366302; trace=019b81c9-040a-7a90-99ed-d3fbe68a411a,id=019b81c9-040a-7a90-99ed-d410528b18c3; trace=019b81c9-040a-7a90-99ed-d3fbe68a411a,id=019b81c9-040a-7a90-99ed-d425171b1552; trace=019b81c9-040a-7a90-99ed-d3fbe68a411a,id=019b81c9-040b-7d62-8628-529aadc3c7c4; trace=019b81c9-040c-77c2-8fbc-b9c8009ad7c3,id=019b81c9-040c-77c2-8fbc-b9c8009ad7c3; trace=019b81c9-040c-77c2-8fbc-b9c8009ad7c3,id=019b81c9-040d-7291-8193-55df080624e7; trace=019b81c9-040c-77c2-8fbc-b9c8009ad7c3,id=019b81c9-040d-7291-8193-55e697a2d2b5; trace=019b81c9-040c-77c2-8fbc-b9c8009ad7c3,id=019b81c9-040d-7291-8193-55f701b4bd6d; trace=019b81c9-040c-77c2-8fbc-b9c8009ad7c3,id=019b81c9-040e-7d42-b0ab-9aa162b2a654; trace=019b81c9-0411-7b72-b49e-3a504ab72198,id=019b81c9-0411-7b72-b49e-3a504ab72198; trace=019b81c9-0411-7b72-b49e-3a504ab72198,id=019b81c9-0412-7c42-8bb8-b12c52c4901a; trace=019b81c9-0411-7b72-b49e-3a504ab72198,id=019b81c9-0413-7160-9371-3bb4670286e6; trace=019b81c9-0411-7b72-b49e-3a504ab72198,id=019b81c9-0413-7160-9371-3bc6b9904ae0; trace=019b81c9-0411-7b72-b49e-3a504ab72198,id=019b81c9-0413-7160-9371-3bdc3192e8a6
       > Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("HTTPSConnection(host=\'api.smith.langchain.com\', port=443): Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
       > Content-Length: 91059
       > API Key: foooo
       > post: trace=019b81c9-04c4-79f1-8755-87ad8fd3c2a9,id=019b81c9-04c4-79f1-8755-87ad8fd3c2a9; trace=019b81c9-04c6-7943-8e5c-87fac5ca395c,id=019b81c9-04c6-7943-8e5c-87fac5ca395c; trace=019b81c9-0b9f-7d91-85c5-4ccc658dc754,id=019b81c9-0b9f-7d91-85c5-4ccc658dc754; trace=019b81c9-0c17-7d73-92f2-056a64574771,id=019b81c9-0c17-7d73-92f2-056a64574771; trace=019b81c9-0c2c-7b61-b43e-e00b52e91597,id=019b81c9-0c2c-7b61-b43e-e00b52e91597; trace=019b81c9-0c41-7bf3-a9af-c9aa82ce6d7c,id=019b81c9-0c41-7bf3-a9af-c9aa82ce6d7c; trace=019b81c9-0c56-7b73-986a-af94718909ea,id=019b81c9-0c56-7b73-986a-af94718909ea; trace=019b81c9-10c1-7d92-b92a-e5794b478dc4,id=019b81c9-10c1-7d92-b92a-e5794b478dc4; trace=019b81c9-10c3-7102-8bf6-447e69599753,id=019b81c9-10c3-7102-8bf6-447e69599753; trace=019b81c9-10c5-76c0-9bc3-80440d48ab51,id=019b81c9-10c5-76c0-9bc3-80440d48ab51; trace=019b81c9-10d7-7a92-bf0b-db23f9623718,id=019b81c9-10d7-7a92-bf0b-db23f9623718; trace=019b81c9-10d9-7cf0-863e-88b706237437,id=019b81c9-10d9-7cf0-863e-88b706237437; trace=019b81c9-10fc-7ab2-b60e-67e1be548e92,id=019b81c9-10fc-7ab2-b60e-67e1be548e92; trace=019b81c9-10fe-7982-b5ee-29d8e9157036,id=019b81c9-10fe-7982-b5ee-29d8e9157036; trace=019b81c9-1100-7152-b7c6-7e4b0d0885e2,id=019b81c9-1100-7152-b7c6-7e4b0d0885e2; trace=019b81c9-1105-7e83-8cae-0dc2d0371bf5,id=019b81c9-1105-7e83-8cae-0dc2d0371bf5; trace=019b81c9-1110-79e3-9a82-e800d22541db,id=019b81c9-1110-79e3-9a82-e800d22541db; trace=019b81c9-1112-7a23-b92d-556e946ddd4a,id=019b81c9-1112-7a23-b92d-556e946ddd4a; trace=019b81c9-1113-7420-906e-b74478eeaef5,id=019b81c9-1113-7420-906e-b74478eeaef5; trace=019b81c9-1115-7430-a462-c0f284deb40a,id=019b81c9-1115-7430-a462-c0f284deb40a; trace=019b81c9-1117-7321-a14f-3d98c1949c3a,id=019b81c9-1117-7321-a14f-3d98c1949c3a; trace=019b81c9-1118-78c1-b501-e82d4664b541,id=019b81c9-1118-78c1-b501-e82d4664b541; trace=019b81c9-11cc-74f0-9299-d8f15b04a881,id=019b81c9-11cc-74f0-9299-d8f15b04a881; trace=019b81c9-11cd-7942-8276-7d79f049ff13,id=019b81c9-11cd-7942-8276-7d79f049ff13; trace=019b81c9-11cd-7942-8276-7d81d0096f9c,id=019b81c9-11cd-7942-8276-7d81d0096f9c; trace=019b81c9-11cf-7dc3-9472-c52f325541c6,id=019b81c9-11cf-7dc3-9472-c52f325541c6; trace=019b81c9-11d0-7530-9d7e-82efc9e4889a,id=019b81c9-11d0-7530-9d7e-82efc9e4889a; trace=019b81c9-11d1-7f40-a1ab-10931438e790,id=019b81c9-11d1-7f40-a1ab-10931438e790; trace=019b81c9-11e3-7fa1-a8fd-584ca33bf8c4,id=019b81c9-11e3-7fa1-a8fd-584ca33bf8c4; trace=019b81c9-11ed-7c41-9b08-157c0bc25f0c,id=019b81c9-11ed-7c41-9b08-157c0bc25f0c; trace=019b81c9-11ef-7c22-aaa0-b65527013352,id=019b81c9-11ef-7c22-aaa0-b65527013352; trace=019b81c9-11f5-7ee1-ba28-c55c6f34733d,id=019b81c9-11f5-7ee1-ba28-c55c6f34733d; trace=019b81c9-1210-7591-bc0d-a4a4708505f2,id=019b81c9-1210-7591-bc0d-a4a4708505f2; trace=019b81c9-1214-7a61-bf0d-5775f033e815,id=019b81c9-1214-7a61-bf0d-5775f033e815; trace=019b81c9-1216-7c73-bddf-1b8eb796a906,id=019b81c9-1216-7c73-bddf-1b8eb796a906; trace=019b81c9-121b-77e1-a5ac-54f4ba4e75c0,id=019b81c9-121b-77e1-a5ac-54f4ba4e75c0; trace=019b81c9-121e-7731-af62-4b11cc08724f,id=019b81c9-121e-7731-af62-4b11cc08724f; trace=019b81c9-121e-7731-af62-4b24af5a0251,id=019b81c9-121e-7731-af62-4b24af5a0251; trace=019b81c9-1222-7601-9e56-d4f8eef54cdc,id=019b81c9-1222-7601-9e56-d4f8eef54cdc; trace=019b81c9-1223-7392-8ffb-c616ed9c534e,id=019b81c9-1223-7392-8ffb-c616ed9c534e; trace=019b81c9-1226-7921-921e-78e95a695c82,id=019b81c9-1226-7921-921e-78e95a695c82; trace=019b81c9-1226-7921-921e-78fab756197e,id=019b81c9-1226-7921-921e-78fab756197e; trace=019b81c9-122b-7a01-98cd-1a5ad8d4e8c1,id=019b81c9-122b-7a01-98cd-1a5ad8d4e8c1; trace=019b81c9-122c-7791-87ab-a29cd78d305a,id=019b81c9-122c-7791-87ab-a29cd78d305a; trace=019b81c9-1230-7960-bb8f-6df045003cc1,id=019b81c9-1230-7960-bb8f-6df045003cc1; trace=019b81c9-1234-7cc0-834f-38997e9465d3,id=019b81c9-1234-7cc0-834f-38997e9465d3; trace=019b81c9-1236-7670-aee9-d6df55a99da1,id=019b81c9-1236-7670-aee9-d6df55a99da1; trace=019b81c9-123c-7292-b265-9d7c48daa375,id=019b81c9-123c-7292-b265-9d7c48daa375; trace=019b81c9-1243-7912-9eb3-93acfe00fd3e,id=019b81c9-1243-7912-9eb3-93acfe00fd3e; trace=019b81c9-1249-7631-9a7d-82c8cf6ca080,id=019b81c9-1249-7631-9a7d-82c8cf6ca080
       > Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("HTTPSConnection(host=\'api.smith.langchain.com\', port=443): Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
       > Content-Length: 50989
       > API Key: foooo
       > post: trace=019b81c9-1478-7c21-be60-745f3c7725b6,id=019b81c9-1478-7c21-be60-745f3c7725b6; trace=019b81c9-147a-7ea3-8d8c-85bb47c6266f,id=019b81c9-147a-7ea3-8d8c-85bb47c6266f; trace=019b81c9-147c-7542-b2c5-e18b336678f5,id=019b81c9-147c-7542-b2c5-e18b336678f5; trace=019b81c9-147d-7a72-92d3-5a418cd9ab43,id=019b81c9-147d-7a72-92d3-5a418cd9ab43; trace=019b81c9-147f-7db1-b416-096d60f2d57a,id=019b81c9-147f-7db1-b416-096d60f2d57a; trace=019b81c9-1481-74a2-bc28-a65ef84f6b79,id=019b81c9-1481-74a2-bc28-a65ef84f6b79; trace=019b81c9-1482-7fd2-a6fc-d9cb63e90c80,id=019b81c9-1482-7fd2-a6fc-d9cb63e90c80; trace=019b81c9-1484-73f2-a5f5-ca68ff7912a0,id=019b81c9-1484-73f2-a5f5-ca68ff7912a0; trace=019b81c9-1486-7463-8bab-8465286164ac,id=019b81c9-1486-7463-8bab-8465286164ac; trace=019b81c9-1487-7cd2-9876-ce424d4b372d,id=019b81c9-1487-7cd2-9876-ce424d4b372d; trace=019b81c9-1489-7be0-bc9f-c4f6f4887981,id=019b81c9-1489-7be0-bc9f-c4f6f4887981; trace=019b81c9-148b-75b0-bbec-661da5d97c1c,id=019b81c9-148b-75b0-bbec-661da5d97c1c; trace=019b81c9-148c-7a90-be3f-f32d2bd0fc0e,id=019b81c9-148c-7a90-be3f-f32d2bd0fc0e; trace=019b81c9-148e-7fd0-97aa-b5b94322624e,id=019b81c9-148e-7fd0-97aa-b5b94322624e; trace=019b81c9-148e-7fd0-97aa-b5c34d10fee5,id=019b81c9-148e-7fd0-97aa-b5c34d10fee5; trace=019b81c9-1490-7881-88f1-b00c046d7ffc,id=019b81c9-1490-7881-88f1-b00c046d7ffc; trace=019b81c9-149c-7c30-98ed-49b0c2ae1ade,id=019b81c9-149c-7c30-98ed-49b0c2ae1ade; trace=019b81c9-149d-7ec1-9394-10e7d8f7d7ca,id=019b81c9-149d-7ec1-9394-10e7d8f7d7ca; trace=019b81c9-149f-7931-b071-2c1b9b98bd94,id=019b81c9-149f-7931-b071-2c1b9b98bd94; trace=019b81c9-14a0-7271-beac-c06d3e7ea36a,id=019b81c9-14a0-7271-beac-c06d3e7ea36a; trace=019b81c9-14a3-7bf2-a70a-e1997e8c1f23,id=019b81c9-14a3-7bf2-a70a-e1997e8c1f23; trace=019b81c9-14a8-7071-a568-50a664ad147b,id=019b81c9-14a8-7071-a568-50a664ad147b; trace=019b81c9-14b7-7013-9011-69e5e1296d73,id=019b81c9-14b7-7013-9011-69e5e1296d73; trace=019b81c9-14b8-79a1-ab75-725094561606,id=019b81c9-14b8-79a1-ab75-725094561606; trace=019b81c9-14b9-7522-8d6a-e7e592c9589a,id=019b81c9-14b9-7522-8d6a-e7e592c9589a; trace=019b81c9-14ba-7883-9362-bba7901fc04d,id=019b81c9-14ba-7883-9362-bba7901fc04d; trace=019b81c9-14bb-7d93-8ec6-c1f11b4d6a15,id=019b81c9-14bb-7d93-8ec6-c1f11b4d6a15; trace=019b81c9-14bb-7d93-8ec6-c20ef90183b6,id=019b81c9-14bb-7d93-8ec6-c20ef90183b6; trace=019b81c9-14bd-7602-b349-7f94d2a69d4f,id=019b81c9-14bd-7602-b349-7f94d2a69d4f; trace=019b81c9-14bd-7602-b349-7fa967d6a258,id=019b81c9-14bd-7602-b349-7fa967d6a258; trace=019b81c9-14bf-7b53-9d8e-03fc9b3e15cf,id=019b81c9-14bf-7b53-9d8e-03fc9b3e15cf; trace=019b81c9-14bf-7b53-9d8e-0406da069d06,id=019b81c9-14bf-7b53-9d8e-0406da069d06; trace=019b81c9-14c1-79f3-9120-d6567eb3657d,id=019b81c9-14c1-79f3-9120-d6567eb3657d; trace=019b81c9-14c1-79f3-9120-d66c75066574,id=019b81c9-14c1-79f3-9120-d66c75066574; trace=019b81c9-14c2-72c2-adb8-33c0e5917ecc,id=019b81c9-14c2-72c2-adb8-33c0e5917ecc; trace=019b81c9-14c3-7a52-b633-702e425913df,id=019b81c9-14c3-7a52-b633-702e425913df; trace=019b81c9-14c4-78c1-9bb7-2d2c900471ce,id=019b81c9-14c4-78c1-9bb7-2d2c900471ce; trace=019b81c9-14c5-7e11-92a7-f81a212ce4e3,id=019b81c9-14c5-7e11-92a7-f81a212ce4e3; trace=019b81c9-14c6-71b0-8590-4adf745972f7,id=019b81c9-14c6-71b0-8590-4adf745972f7; trace=019b81c9-14c7-78a3-bc0d-043036780e61,id=019b81c9-14c7-78a3-bc0d-043036780e61; trace=019b81c9-14c8-7451-a1d2-b2836b220505,id=019b81c9-14c8-7451-a1d2-b2836b220505; trace=019b81c9-14c9-7283-acd9-a0fcef8f9197,id=019b81c9-14c9-7283-acd9-a0fcef8f9197; trace=019b81c9-155b-7690-80fd-bff73415da9e,id=019b81c9-155b-7690-80fd-bff73415da9e; trace=019b81c9-155d-7e71-8ce2-c320a526548b,id=019b81c9-155d-7e71-8ce2-c320a526548b; trace=019b81c9-1560-7ff1-aa48-84d9a4963c85,id=019b81c9-1560-7ff1-aa48-84d9a4963c85; trace=019b81c9-1561-7463-bf83-37e1a536a0b0,id=019b81c9-1561-7463-bf83-37e1a536a0b0; trace=019b81c9-15cb-7780-ac37-dc37f6180fe5,id=019b81c9-15cb-7780-ac37-dc37f6180fe5; trace=019b81c9-15cd-72b2-b5f3-4e691bbac4a3,id=019b81c9-15cd-72b2-b5f3-4e691bbac4a3; trace=019b81c9-15cf-7593-ac98-70aaeb1f9aee,id=019b81c9-15cf-7593-ac98-70aaeb1f9aee; trace=019b81c9-15d1-70f3-9472-6e7a288bd723,id=019b81c9-15d1-70f3-9472-6e7a288bd723
       > Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError('HTTPSConnectionPool(host=\'api.smith.langchain.com\', port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError("HTTPSConnection(host=\'api.smith.langchain.com\', port=443): Failed to resolve \'api.smith.langchain.com\' ([Errno -3] Temporary failure in name resolution)"))'))
       > Content-Length: 1714
       > API Key: foooo
       > post: trace=019b81c9-15d3-7ac1-b977-18bc7d856260,id=019b81c9-15d3-7ac1-b977-18bc7d856260
       For full logs, run:
         nix log /nix/store/lzmj7y7mzqcrni6hi35ayx5l39w5jryj-python3.13-langchain-community-0.4.1.drv

### System metadata

[spiage@i9:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260103.1df649c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/261ikppai9f6vyj5c2q6zanvs5m2785n-source`

### Notify maintainers

@natsukium @sarahec

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476486
