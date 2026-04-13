From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: fix build on darwin
Date: Mon, 13 Apr 2026 04:50:58 +0000
Message-ID: <509438.r4096459047@nixpkgs.nixlore.dev>
In-Reply-To: <509438@nixpkgs.nixlore.dev>
References: <509438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509438#pullrequestreview-4096459047
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[Build 326318605](https://hydra.nixos.org/build/326318605) (aarch64-darwin) hits SIGTRAP at `[1768/4373]` on `test_asof_join_inequalities.test`. The x86_64-darwin [build 326318607](https://hydra.nixos.org/build/326318607) passes. The [nixpkgs-review](https://github.com/NixOS/nixpkgs/pull/505056#issuecomment-4157285175) in #505056 passed this test nondeterministically (identical derivation, different timing).

The root cause is UB in duckdb's `PhysicalRangeJoin` C++ code (shared by `PhysicalIEJoin` and `PhysicalPiecewiseMergeJoin`). In the Release build (`-O3 -DNDEBUG`), `D_ASSERT` is compiled out and no sanitizers are active, so the SIGTRAP is Apple Clang's optimizer proving a code path is UB and replacing it with a `brk` trap instruction. This is aarch64-darwin specific because (a) Apple Clang is more aggressive than linux Clang at exploiting UB for codegen, and (b) ARM's weak memory ordering exposes data races masked by x86 TSO.

The `test_asof_join_inequalities.test` crash is not in the native `PhysicalAsOfJoin` implementation. That test loops `PRAGMA debug_asof_iejoin` over `{False, True}`, and the `True` iteration forces the IEJoin code path, hitting the same UB as the iejoin tests.

The complete exclusion set should thus be determined by which tests route through `PhysicalRangeJoin` infrastructure. From `plan_comparison_join.cpp`: 2+ inequality conditions with cardinality >= `merge_join_threshold` (1000) routes to `PhysicalIEJoin`; 1 inequality condition above `nested_loop_join_threshold` (5) routes to `PhysicalPiecewiseMergeJoin`. Tests with equality conditions route to `PhysicalHashJoin` (safe), and small data falls through to `PhysicalNestedLoopJoin` (safe).

Here is a patch against current master that replaces the existing exclusion block with the complete set and an updated comment reflecting the presumed mechanism:

```diff
diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 905eab0038ee..b2841d8e7ea2 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -123,8 +123,12 @@ stdenv.mkDerivation (finalAttrs: {
           "test/sql/aggregate/aggregates/histogram_table_function.test"
         ]
         ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          # SIGTRAP during iejoin tests on aarch64-darwin (with and without sandbox)
-          # iejoin implementation rewritten in 1.5.x with new parallel task scheduling
+          # UB in PhysicalRangeJoin (shared by IEJoin and PiecewiseMergeJoin) causes
+          # Apple Clang at -O3 to emit brk trap instructions on aarch64-darwin.
+          # Affects any test routing through PhysicalIEJoin (2+ inequality conditions,
+          # cardinality >= merge_join_threshold) or forcing IEJoin via debug_asof_iejoin.
+          "test/sql/join/iejoin/iejoin_issue_6314.test_slow"
           "test/sql/join/iejoin/iejoin_issue_6861.test"
           "test/sql/join/iejoin/iejoin_issue_7278.test"
           "test/sql/join/iejoin/iejoin_projection_maps.test"
@@ -138,7 +142,13 @@ stdenv.mkDerivation (finalAttrs: {
           "test/sql/join/iejoin/test_iejoin_null_keys.test"
           "test/sql/join/iejoin/test_iejoin_overlaps.test"
           "test/sql/join/iejoin/test_iejoin_predicate.test"
+          "test/sql/join/iejoin/test_iejoin_sort_tasks.test_slow"
           "test/sql/join/iejoin/test_iesemijoin.test"
+          # asof tests that loop debug_asof_iejoin=True, forcing the IEJoin path
+          "test/sql/join/asof/test_asof_join_inequalities.test"
+          "test/sql/join/asof/test_asof_join_missing.test_slow"
+          # 10240-row inequality join routing to IEJoin via plan_comparison_join.cpp
+          "test/sql/join/test_complex_range_join.test"
         ]
       );
       LD_LIBRARY_PATH = lib.optionalString stdenv.hostPlatform.isDarwin "DY" + "LD_LIBRARY_PATH";
```

Let me know if you prefer to review and apply to this PR or prefer we split these updates out into a new PR. 

Hopefully this will help to avoid playing hydra "CI golf" trying to "whac-a-mole" each of these one-by-one.
