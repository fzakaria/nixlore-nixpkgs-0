From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatten-references-graph: split_paths always returns all three keys
Date: Sun, 04 Oct 2026 07:05:15 +0000
Message-ID: <570081.patch.f70ee4d2227e@nixpkgs.nixlore.dev>
In-Reply-To: <570081@nixpkgs.nixlore.dev>
References: <570081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570081/commits/f70ee4d2227ea3eaec2759cc33459a2e09c9a509
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously split_paths used valfilter to strip empty subgraphs, so the
"common" key could be absent when no shared dependencies exist. This
caused a KeyError when a downstream DSL pipeline used ["over", "common",
[...]], unlike subcomponent_out/subcomponent_in which always return both
keys unconditionally.

split_paths now always returns {"main", "common", "rest"} with empty
graphs instead of omitting keys. The two early-exit paths and the final
return are updated accordingly. Tests are updated to match.

Assisted-by: claude-sonnet-4-6
---
 .../flatten_references_graph/split_paths.py   | 20 +++++-------
 .../split_paths_test.py                       | 31 +++++++++++++++++--
 2 files changed, 36 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths.py b/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths.py
index 31595c950c9a..60691bec13b5 100644
--- a/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths.py
+++ b/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths.py
@@ -5,6 +5,7 @@ from .lib import (
     debug,
     debug_plot,
     DEBUG_PLOT,
+    empty_directed_graph,
     find_vertex_by_name_or_none,
     graph_is_empty,
     is_None,
@@ -111,7 +112,7 @@ def split_paths(split_paths, graph_in):
             debug_plot(graph_in, f"{graph_name_prefix}input", layout=layout)
             debug_plot(graph_in, f"{graph_name_prefix}result", layout=layout)
 
-        return {"rest": graph_in}
+        return {"main": empty_directed_graph(), "common": empty_directed_graph(), "rest": graph_in}
 
     # If graph has multiple roots, add a single one connecting all existing
     # roots to make it easy to split the graph into 2 sets of vertices after
@@ -135,7 +136,7 @@ def split_paths(split_paths, graph_in):
                 vertex_color="green"
             )
 
-        return {"main": graph_in}
+        return {"main": graph_in, "common": empty_directed_graph(), "rest": empty_directed_graph()}
 
     # Copy graph if coerce_to_singly_rooted_graph has not already created
     # a copy, since we are going to mutate the graph and don"t want to
@@ -214,14 +215,9 @@ def split_paths(split_paths, graph_in):
 
     debug('result_values', result_values[0].vs["name"])
 
-    return tlz.valfilter(
-        tlz.complement(graph_is_empty),
-        dict(zip(
-            result_keys,
-            (
-                result_values if root_name != fake_root_name
-                # If root was added, remove it
-                else tlz.map(remove_vertex(fake_root_name), result_values)
-            )
-        ))
+    result_values_final = (
+        result_values if root_name != fake_root_name
+        else list(tlz.map(remove_vertex(fake_root_name), result_values))
     )
+
+    return dict(zip(result_keys, result_values_final))
diff --git a/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths_test.py b/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths_test.py
index a3c129f7b382..7309434560b8 100644
--- a/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths_test.py
+++ b/pkgs/by-name/fl/flatten-references-graph/src/flatten_references_graph/split_paths_test.py
@@ -65,10 +65,20 @@ class Test(
         input_graph = make_test_graph()
 
         result = self.assertResultKeys(
-            ["rest"],
+            ["main", "common", "rest"],
             split_paths([], input_graph)
         )
 
+        self.assertGraphEqual(
+            result["main"],
+            directed_graph([])
+        )
+
+        self.assertGraphEqual(
+            result["common"],
+            directed_graph([])
+        )
+
         self.assertGraphEqual(
             result["rest"],
             input_graph
@@ -79,10 +89,20 @@ class Test(
 
         def test_empty(paths):
             result = self.assertResultKeys(
-                ["rest"],
+                ["main", "common", "rest"],
                 split_paths(paths, empty_graph)
             )
 
+            self.assertGraphEqual(
+                result["main"],
+                directed_graph([])
+            )
+
+            self.assertGraphEqual(
+                result["common"],
+                directed_graph([])
+            )
+
             self.assertGraphEqual(
                 result["rest"],
                 empty_graph
@@ -159,7 +179,7 @@ class Test(
 
     def test_split_no_common(self):
         result = self.assertResultKeys(
-            ["main", "rest"],
+            ["main", "common", "rest"],
             split_paths(["D"], make_test_graph())
         )
 
@@ -182,3 +202,8 @@ class Test(
                 pick_keys(["Root1", "B", "X"], vertex_props_dict).items()
             )
         )
+
+        self.assertGraphEqual(
+            result["common"],
+            directed_graph([])
+        )
