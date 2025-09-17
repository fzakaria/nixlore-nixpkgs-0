From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] ci.eval.compare: remove the duplicate cpuTime key
Date: Wed, 17 Sep 2025 00:59:31 +0000
Message-ID: <443620.patch.c9860ef95c7d@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/c9860ef95c7d87622f4d5a4c4158e3efae1a4a02
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 68ebd2d0236e..7c536b6330c8 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -24,6 +24,9 @@ def flatten_data(json_data: dict) -> dict:
     "gc.heapSize": 5404549120
     ...
 
+    See https://github.com/NixOS/nix/blob/187520ce88c47e2859064704f9320a2d6c97e56e/src/libexpr/eval.cc#L2846
+    for the ultimate source of this data.
+
     Args:
         json_data (dict): JSON data containing metrics.
     Returns:
@@ -31,6 +34,10 @@ def flatten_data(json_data: dict) -> dict:
     """
     flat_metrics = {}
     for key, value in json_data.items():
+        # This key is duplicated as `time.cpu`; we keep that copy.
+        if key == "cpuTime":
+            continue
+
         if isinstance(value, (int, float)):
             flat_metrics[key] = value
         elif isinstance(value, dict):
@@ -80,7 +87,7 @@ def load_all_metrics(path: Path) -> dict:
 
 
 def metric_sort_key(name: str) -> str:
-    if name in ("cpuTime", "time.cpu", "time.gc", "time.gcFraction"):
+    if name in ("time.cpu", "time.gc", "time.gcFraction"):
         return (1, name)
     elif name.startswith("gc"):
         return (2, name)
