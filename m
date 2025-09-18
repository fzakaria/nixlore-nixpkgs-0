From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] ci.eval.compare: assert types in flatten_data
Date: Thu, 18 Sep 2025 13:40:43 +0000
Message-ID: <444030.patch.17decc0429dd@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/17decc0429dd7fdd875f4ea50eff192bb87f7827
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e83e900874e10e17a4ba1e4e7ae720f48268ec1f)
---
 ci/eval/compare/cmp-stats.py | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 14bd4e029dea..c4d58732b87f 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -29,12 +29,18 @@ def flatten_data(json_data: dict) -> dict:
         dict: Flattened metrics with keys as metric names.
     """
     flat_metrics = {}
-    for k, v in json_data.items():
-        if isinstance(v, (int, float)):
-            flat_metrics[k] = v
-        elif isinstance(v, dict):
-            for sub_k, sub_v in v.items():
-                flat_metrics[f"{k}.{sub_k}"] = sub_v
+    for key, value in json_data.items():
+        if isinstance(value, (int, float)):
+            flat_metrics[key] = value
+        elif isinstance(value, dict):
+            for subkey, subvalue in value.items():
+                assert isinstance(subvalue, (int, float)), subvalue
+                flat_metrics[f"{key}.{subkey}"] = subvalue
+        else:
+            assert isinstance(value, (float, int, dict)), (
+                f"Value `{value}` has unexpected type"
+            )
+
     return flat_metrics
 
 
