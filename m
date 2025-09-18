From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] ci.eval.compare: make the table format using tabulate not manually
Date: Thu, 18 Sep 2025 13:40:45 +0000
Message-ID: <444030.patch.b692055537d6@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/b692055537d667cbcc0dee957a36d8322b3eb7a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3edc1e204e76a564b9e0920be1ab336f703c7cb3)
---
 ci/eval/compare/cmp-stats.py | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index b059c486fa18..f7c26ef8567d 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -94,25 +94,16 @@ def dataframe_to_markdown(df: pd.DataFrame) -> str:
 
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
