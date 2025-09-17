From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] ci.eval.compare: make the table format using tabulate not manually
Date: Wed, 17 Sep 2025 00:59:28 +0000
Message-ID: <443620.patch.3edc1e204e76@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/3edc1e204e76a564b9e0920be1ab336f703c7cb3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 069f54d7fb21..5bb54fea51c4 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -95,25 +95,16 @@ def dataframe_to_markdown(df: pd.DataFrame) -> str:
 
     # Header (get column names and format them)
     headers = [str(column) for column in df.columns]
-    table = []
-
-    # Iterate over rows to build Markdown rows
-    for _, row in df.iterrows():
-        # Check for no change and NaN in p_value/t_stat
-        row_values = []
-        for val in row:
-            if isinstance(val, (float, int)):
-                if np.isnan(val):
-                    row_values.append("-")  # Custom symbol for NaN
-                elif val == 0:
-                    row_values.append("-")  # Custom symbol for no change
-                else:
-                    row_values.append(f"{val:.4f}")
-            else:
-                row_values.append(str(val))
-        table.append(row_values)
-
-    return tabulate(table, headers, tablefmt="github")
+    table = [
+        [
+            row["metric"],
+            # Check for no change and NaN in p_value/t_stat
+            *[None if np.isnan(val) or np.allclose(val, 0) else val for val in row[1:]],
+        ]
+        for _, row in df.iterrows()
+    ]
+
+    return tabulate(table, headers, tablefmt="github", floatfmt=".4f", missingval="-")
 
 
 def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.DataFrame:
