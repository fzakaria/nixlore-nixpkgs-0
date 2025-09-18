From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] ci.eval.compare: allow before_vals == 1 but avoid the t-test
Date: Thu, 18 Sep 2025 13:40:39 +0000
Message-ID: <444030.patch.8352e6a4f587@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/8352e6a4f587b2998283501db09b06b3cd4cac18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4bc54e7a3a9494b901453b4b7ecafc93b3b3dd23)
---
 ci/eval/compare/cmp-stats.py | 39 +++++++++++++++++++++---------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 0b6bbb55af90..e05b63401973 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -116,25 +116,32 @@ def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.Data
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
