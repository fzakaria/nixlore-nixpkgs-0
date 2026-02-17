From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Tue, 17 Feb 2026 18:53:42 +0000
Message-ID: <477892.c3916539344@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3916539344
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucperkins 

As I mentioned in my previous message - not specifying `doCheck = false` results in the build failing on Linux, here's my `nixpkgs-review pr 477892` attempt from today after your newest changes:

```
error: Cannot build '/nix/store/sm13cdww0lyn2i0j341qh7kvcxpli8iq-pg_search-0.21.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/xyhn4zfmxval1lk3i4r6qj227zgrwlcs-pg_search-0.21.8
       Last 25 log lines:
       >     postgres::types_arrow::tests::pg_test_arrow_float64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_int64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_inet
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_json
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_jsonb
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_text
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_uuid
       >     postgres::types_arrow::tests::pg_test_arrow_timestamp_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_to_datum_nulls
       >     postgres::types_arrow::tests::pg_test_arrow_uint64_to_datum
       >     postgres::utils::tests::pg_xid_precedes_or_equals_test
       >     query::builder::tests::pg_test_query_only_builder
       >     query::builder::tests::pg_test_query_tree_builder
       >     query::tests::pg_test_is_full_scan_query_base_cases
       >     query::tests::pg_test_is_full_scan_query_boolean_mixed
       >     query::tests::pg_test_is_full_scan_query_boolean_must_not
       >     query::tests::pg_test_is_full_scan_query_boolean_must_only
       >     query::tests::pg_test_is_full_scan_query_boolean_should_only
       >     query::tests::pg_test_is_full_scan_query_disjunction_max
       >     query::tests::pg_test_is_full_scan_query_nested_queries
       >     query::tests::pg_test_is_full_scan_query_wrapper_queries
       >
       > test result: FAILED. 26 passed; 69 failed; 0 ignored; 0 measured; 0 filtered out; finished in 235.16s
       >
       > error: test failed, to rerun pass `-p pg_search --lib`
       For full logs, run:
         nix log /nix/store/sm13cdww0lyn2i0j341qh7kvcxpli8iq-pg_search-0.21.8.drv
error: Cannot build '/nix/store/k98707cx103naxnr0j1ickvfpb6g0nqy-pg_search-0.21.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/q6x6gdpk44p94ss20kvn4jsl8fk8ipln-pg_search-0.21.8
       Last 25 log lines:
       >     postgres::types_arrow::tests::pg_test_arrow_float64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_int64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_inet
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_json
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_jsonb
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_text
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_uuid
       >     postgres::types_arrow::tests::pg_test_arrow_timestamp_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_to_datum_nulls
       >     postgres::types_arrow::tests::pg_test_arrow_uint64_to_datum
       >     postgres::utils::tests::pg_xid_precedes_or_equals_test
       >     query::builder::tests::pg_test_query_only_builder
       >     query::builder::tests::pg_test_query_tree_builder
       >     query::tests::pg_test_is_full_scan_query_base_cases
       >     query::tests::pg_test_is_full_scan_query_boolean_mixed
       >     query::tests::pg_test_is_full_scan_query_boolean_must_not
       >     query::tests::pg_test_is_full_scan_query_boolean_must_only
       >     query::tests::pg_test_is_full_scan_query_boolean_should_only
       >     query::tests::pg_test_is_full_scan_query_disjunction_max
       >     query::tests::pg_test_is_full_scan_query_nested_queries
       >     query::tests::pg_test_is_full_scan_query_wrapper_queries
       >
       > test result: FAILED. 26 passed; 69 failed; 0 ignored; 0 measured; 0 filtered out; finished in 244.26s
       >
       > error: test failed, to rerun pass `-p pg_search --lib`
       For full logs, run:
         nix log /nix/store/k98707cx103naxnr0j1ickvfpb6g0nqy-pg_search-0.21.8.drv
error: Cannot build '/nix/store/064z7ck5yibmfsjbfn09akaj6w1j25gn-pg_search-0.21.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/jg4rx26qmnhlhp3n7md32l9l2gb4w9n3-pg_search-0.21.8
       Last 25 log lines:
       >     postgres::types_arrow::tests::pg_test_arrow_float64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_int64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_inet
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_json
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_jsonb
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_text
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_uuid
       >     postgres::types_arrow::tests::pg_test_arrow_timestamp_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_to_datum_nulls
       >     postgres::types_arrow::tests::pg_test_arrow_uint64_to_datum
       >     postgres::utils::tests::pg_xid_precedes_or_equals_test
       >     query::builder::tests::pg_test_query_only_builder
       >     query::builder::tests::pg_test_query_tree_builder
       >     query::tests::pg_test_is_full_scan_query_base_cases
       >     query::tests::pg_test_is_full_scan_query_boolean_mixed
       >     query::tests::pg_test_is_full_scan_query_boolean_must_not
       >     query::tests::pg_test_is_full_scan_query_boolean_must_only
       >     query::tests::pg_test_is_full_scan_query_boolean_should_only
       >     query::tests::pg_test_is_full_scan_query_disjunction_max
       >     query::tests::pg_test_is_full_scan_query_nested_queries
       >     query::tests::pg_test_is_full_scan_query_wrapper_queries
       >
       > test result: FAILED. 26 passed; 69 failed; 0 ignored; 0 measured; 0 filtered out; finished in 246.06s
       >
       > error: test failed, to rerun pass `-p pg_search --lib`
       For full logs, run:
         nix log /nix/store/064z7ck5yibmfsjbfn09akaj6w1j25gn-pg_search-0.21.8.drv
error: Cannot build '/nix/store/dx7l6ya295brkd5cpq6avgnx46dcg7y2-pg_search-0.21.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/dp4f5q3xsh09sg5l0fnf5kjk1z6ypw1j-pg_search-0.21.8
       Last 25 log lines:
       >     postgres::types_arrow::tests::pg_test_arrow_float64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_int64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_inet
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_json
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_jsonb
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_text
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_uuid
       >     postgres::types_arrow::tests::pg_test_arrow_timestamp_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_to_datum_nulls
       >     postgres::types_arrow::tests::pg_test_arrow_uint64_to_datum
       >     postgres::utils::tests::pg_xid_precedes_or_equals_test
       >     query::builder::tests::pg_test_query_only_builder
       >     query::builder::tests::pg_test_query_tree_builder
       >     query::tests::pg_test_is_full_scan_query_base_cases
       >     query::tests::pg_test_is_full_scan_query_boolean_mixed
       >     query::tests::pg_test_is_full_scan_query_boolean_must_not
       >     query::tests::pg_test_is_full_scan_query_boolean_must_only
       >     query::tests::pg_test_is_full_scan_query_boolean_should_only
       >     query::tests::pg_test_is_full_scan_query_disjunction_max
       >     query::tests::pg_test_is_full_scan_query_nested_queries
       >     query::tests::pg_test_is_full_scan_query_wrapper_queries
       >
       > test result: FAILED. 26 passed; 69 failed; 0 ignored; 0 measured; 0 filtered out; finished in 141.32s
       >
       > error: test failed, to rerun pass `-p pg_search --lib`
       For full logs, run:
         nix log /nix/store/dx7l6ya295brkd5cpq6avgnx46dcg7y2-pg_search-0.21.8.drv
error: Cannot build '/nix/store/xarjmlkpsspd8dqlsig6hh1jncrvsgmp-pg_search-0.21.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/zcs3z0r4apgz7s11fgdmrjjii9g1vf5d-pg_search-0.21.8
       Last 25 log lines:
       >     postgres::types_arrow::tests::pg_test_arrow_float64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_int64_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_inet
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_json
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_jsonb
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_text
       >     postgres::types_arrow::tests::pg_test_arrow_string_to_datum_uuid
       >     postgres::types_arrow::tests::pg_test_arrow_timestamp_to_datum
       >     postgres::types_arrow::tests::pg_test_arrow_to_datum_nulls
       >     postgres::types_arrow::tests::pg_test_arrow_uint64_to_datum
       >     postgres::utils::tests::pg_xid_precedes_or_equals_test
       >     query::builder::tests::pg_test_query_only_builder
       >     query::builder::tests::pg_test_query_tree_builder
       >     query::tests::pg_test_is_full_scan_query_base_cases
       >     query::tests::pg_test_is_full_scan_query_boolean_mixed
       >     query::tests::pg_test_is_full_scan_query_boolean_must_not
       >     query::tests::pg_test_is_full_scan_query_boolean_must_only
       >     query::tests::pg_test_is_full_scan_query_boolean_should_only
       >     query::tests::pg_test_is_full_scan_query_disjunction_max
       >     query::tests::pg_test_is_full_scan_query_nested_queries
       >     query::tests::pg_test_is_full_scan_query_wrapper_queries
       >
       > test result: FAILED. 26 passed; 69 failed; 0 ignored; 0 measured; 0 filtered out; finished in 80.93s
       >
       > error: test failed, to rerun pass `-p pg_search --lib`
       For full logs, run:
         nix log /nix/store/xarjmlkpsspd8dqlsig6hh1jncrvsgmp-pg_search-0.21.8.drv
error: Cannot build '/nix/store/17nklndmwc1l85f7lxp2v05g5gvkprsv-review-shell.drv'.
       Reason: 5 dependencies failed.
       Output paths:
         /nix/store/bq95c3vhba2j19bqlsa2akdda1qm5ngj-review-shell

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/477892
--------- Report for 'x86_64-linux' ---------
5 packages failed to build:
postgresql14Packages.pg_search postgresql15Packages.pg_search postgresql16Packages.pg_search postgresql17Packages.pg_search postgresql18Packages.pg_search

1 package built:
nixpkgs-manual
```
