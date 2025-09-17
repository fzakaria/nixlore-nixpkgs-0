From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] ci.eval.compare: sort time metrics first, then GC metrics, then everything else
Date: Wed, 17 Sep 2025 00:59:27 +0000
Message-ID: <443620.patch.4eaa094f2020@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/4eaa094f202006a7cefc10790c42139be73d847a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index a7b4bea793da..069f54d7fb21 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -79,8 +79,19 @@ def load_all_metrics(path: Path) -> dict:
     return metrics
 
 
+def metric_sort_key(name: str) -> str:
+    if name in ("cpuTime", "time.cpu", "time.gc", "time.gcFraction"):
+        return (1, name)
+    elif name.startswith("gc"):
+        return (2, name)
+    else:
+        return (3, name)
+
+
 def dataframe_to_markdown(df: pd.DataFrame) -> str:
-    df = df.sort_values(by=df.columns[0], ascending=True)
+    df = df.sort_values(
+        by=df.columns[0], ascending=True, key=lambda s: s.map(metric_sort_key)
+    )
 
     # Header (get column names and format them)
     headers = [str(column) for column in df.columns]
