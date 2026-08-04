From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] azure-cli.extensions-tool: improve filter, list new requirements
Date: Tue, 04 Aug 2026 07:30:12 +0000
Message-ID: <549051.patch.59e2b3e4df3e@nixpkgs.nixlore.dev>
In-Reply-To: <549051@nixpkgs.nixlore.dev>
References: <549051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549051/commits/59e2b3e4df3e204022b8f0bba8e1fa9eae3b6661
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/extensions-tool.py | 35 +++++++++++++++++---
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-tool.py b/pkgs/by-name/az/azure-cli/extensions-tool.py
index ecf8ecda0c9f..24b10937e968 100644
--- a/pkgs/by-name/az/azure-cli/extensions-tool.py
+++ b/pkgs/by-name/az/azure-cli/extensions-tool.py
@@ -187,7 +187,7 @@ def find_extension_version(
         return None
     if ext_name and latest["metadata"]["name"] != ext_name:
         return None
-    if not requirements and "run_requires" in latest["metadata"]:
+    if not requirements and latest["metadata"].get("run_requires"):
         return None
     return latest
 
@@ -450,12 +450,22 @@ def main() -> None:
     logger.info("updating generated extension set")
 
     extensions_remote_filtered = set()
+    extensions_gained_requirements = set()
     for _ext_name, extension in extensions_remote.items():
-        extension = find_and_transform_extension_version(
-            extension, cli_version, args.extension
+        without_req = find_and_transform_extension_version(
+            extension, cli_version, requirements=False
         )
-        if extension:
-            extensions_remote_filtered.add(extension)
+        if without_req:
+            extensions_remote_filtered.add(without_req)
+            continue
+        # The latest compatible version was dropped by the requirement-less
+        # filter, i.e. it declares run_requires. Keep track of it so we can tell
+        # extensions that merely gained requirements apart from genuine removals.
+        with_req = find_and_transform_extension_version(
+            extension, cli_version, requirements=True
+        )
+        if with_req:
+            extensions_gained_requirements.add(with_req)
 
     extension_file = (
         Path(repo.working_dir) / "pkgs/by-name/az/azure-cli/extensions-generated.json"
@@ -474,9 +484,24 @@ def main() -> None:
     )
     updated = set(filter(_filter_updated, updated))
 
+    # An extension reported as removed that still has a compatible version in the
+    # index was not actually removed: its latest version now declares
+    # requirements, so the requirement-less filter drops it. Report these
+    # separately and leave them untouched instead of removing them.
+    gained_by_pname = {ext.pname: ext for ext in extensions_gained_requirements}
+    gained_requirements = {
+        (prev, gained_by_pname[prev.pname])
+        for prev in removed
+        if prev.pname in gained_by_pname
+    }
+    removed = {prev for prev in removed if prev.pname not in gained_by_pname}
+
     logger.info("initialized extensions:")
     for ext in init:
         logger.info(f"  {ext.pname} {ext.version}")
+    logger.info("extensions that gained requirements (previously without):")
+    for prev, new in gained_requirements:
+        logger.info(f"  {prev.pname} {prev.version} -> {new.version}")
     logger.info("removed extensions:")
     for ext in removed:
         logger.info(f"  {ext.pname} {ext.version}")
