From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] ci.eval.compare: allow before_vals == 1 but avoid the t-test
Date: Wed, 17 Sep 2025 00:59:22 +0000
Message-ID: <443620.patch.4bc54e7a3a94@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/4bc54e7a3a9494b901453b4b7ecafc93b3b3dd23
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 39 +++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 8d256d10eb9c..87861dd84a03 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -117,25 +117,32 @@ def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.Data
                 before_vals.append(before_metrics[fname][key])
                 after_vals.append(after_metrics[fname][key])
 
-        if len(before_vals) >= 2:
-            before_arr = np.array(before_vals)
-            after_arr = np.array(after_vals)
+        if len(before_vals) == 0:
+            continue
 
-            diff = after_arr - before_arr
-            pct_change = 100 * diff / before_arr
+        before_arr = np.array(before_vals)
+        after_arr = np.array(after_vals)
+
+        diff = after_arr - before_arr
+        pct_change = 100 * diff / before_arr
+
+        # If there are enough values to perform a t-test, do so, otherwise mark NaN
+        if len(before_vals) == 1:
+            t_stat, p_val = [float("NaN")] * 2
+        else:
             t_stat, p_val = ttest_rel(after_arr, before_arr)
 
-            results.append(
-                {
-                    "metric": key,
-                    "mean_before": np.mean(before_arr),
-                    "mean_after": np.mean(after_arr),
-                    "mean_diff": np.mean(diff),
-                    "mean_%_change": np.mean(pct_change),
-                    "p_value": p_val,
-                    "t_stat": t_stat,
-                }
-            )
+        results.append(
+            {
+                "metric": key,
+                "mean_before": np.mean(before_arr),
+                "mean_after": np.mean(after_arr),
+                "mean_diff": np.mean(diff),
+                "mean_%_change": np.mean(pct_change),
+                "p_value": p_val,
+                "t_stat": t_stat,
+            }
+        )
 
     df = pd.DataFrame(results).sort_values("p_value")
     return df
