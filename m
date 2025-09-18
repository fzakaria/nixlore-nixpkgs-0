From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] ci.eval.compare: remove the duplicate cpuTime key
Date: Thu, 18 Sep 2025 13:40:48 +0000
Message-ID: <444030.patch.44b98f2061a3@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/44b98f2061a3383a7deb965ea949886d58a3f836
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9860ef95c7d87622f4d5a4c4158e3efae1a4a02)
---
 ci/eval/compare/cmp-stats.py | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 03ecc5dae981..ac4d702cbc30 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -23,6 +23,9 @@ def flatten_data(json_data: dict) -> dict:
     "gc.heapSize": 5404549120
     ...
 
+    See https://github.com/NixOS/nix/blob/187520ce88c47e2859064704f9320a2d6c97e56e/src/libexpr/eval.cc#L2846
+    for the ultimate source of this data.
+
     Args:
         json_data (dict): JSON data containing metrics.
     Returns:
@@ -30,6 +33,10 @@ def flatten_data(json_data: dict) -> dict:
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
@@ -79,7 +86,7 @@ def load_all_metrics(path: Path) -> dict:
 
 
 def metric_sort_key(name: str) -> str:
-    if name in ("cpuTime", "time.cpu", "time.gc", "time.gcFraction"):
+    if name in ("time.cpu", "time.gc", "time.gcFraction"):
         return (1, name)
     elif name.startswith("gc"):
         return (2, name)
