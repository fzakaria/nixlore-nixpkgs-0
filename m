From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] ci.eval.compare: instead of manually tabulating, use tabulate
Date: Thu, 18 Sep 2025 13:40:41 +0000
Message-ID: <444030.patch.59b03676e9b5@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/59b03676e9b5ccc51f9950c1281e04cfc05ff546
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4101ea3a9a018c8ec7f50880ab82d5c0f795aa6)
---
 ci/eval/compare/cmp-stats.py | 34 +++++++++++++---------------------
 ci/eval/compare/default.nix  |  1 +
 2 files changed, 14 insertions(+), 21 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 3443a6d364e2..82127d0ac809 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -6,6 +6,7 @@ import pandas as pd
 
 from pathlib import Path
 from scipy.stats import ttest_rel
+from tabulate import tabulate
 
 # Define metrics of interest (can be expanded as needed)
 METRIC_PREFIXES = ("nr", "gc")
@@ -76,37 +77,28 @@ def load_all_metrics(path: Path) -> dict:
 
 def dataframe_to_markdown(df: pd.DataFrame) -> str:
     df = df.sort_values(by=df.columns[0], ascending=True)
-    markdown_lines = []
 
     # Header (get column names and format them)
-    header = "\n| " + " | ".join(df.columns) + " |"
-    markdown_lines.append(header)
-    markdown_lines.append("| - " * (len(df.columns)) + "|")  # Separator line
+    headers = [str(column) for column in df.columns]
+    table = []
 
     # Iterate over rows to build Markdown rows
     for _, row in df.iterrows():
-        # TODO: define threshold for highlighting
-        highlight = False
-
-        fmt = lambda x: f"**{x}**" if highlight else f"{x}"
-
         # Check for no change and NaN in p_value/t_stat
         row_values = []
         for val in row:
-            if isinstance(val, float) and np.isnan(
-                val
-            ):  # For NaN values in p-value or t-stat
-                row_values.append("-")  # Custom symbol for NaN
-            elif isinstance(val, float) and val == 0:  # For no change (mean_diff == 0)
-                row_values.append("-")  # Custom symbol for no change
+            if isinstance(val, (float, int)):
+                if np.isnan(val):
+                    row_values.append("-")  # Custom symbol for NaN
+                elif val == 0:
+                    row_values.append("-")  # Custom symbol for no change
+                else:
+                    row_values.append(f"{val:.4f}")
             else:
-                row_values.append(
-                    fmt(f"{val:.4f}" if isinstance(val, float) else str(val))
-                )
-
-        markdown_lines.append("| " + " | ".join(row_values) + " |")
+                row_values.append(str(val))
+        table.append(row_values)
 
-    return "\n".join(markdown_lines)
+    return tabulate(table, headers, tablefmt="github")
 
 
 def perform_pairwise_tests(before_metrics: dict, after_metrics: dict) -> pd.DataFrame:
diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index b0b56cce570a..7b9f03e602a8 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -13,6 +13,7 @@ let
     ps.numpy
     ps.pandas
     ps.scipy
+    ps.tabulate
   ]);
 
   cmp-stats = stdenvNoCC.mkDerivation {
