From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] jetbrains: source builds: fixed & hardened maven deps update script
Date: Wed, 31 Dec 2025 10:33:33 +0000
Message-ID: <475552.patch.626ecdf64f00@nixpkgs.nixlore.dev>
In-Reply-To: <475552@nixpkgs.nixlore.dev>
References: <475552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475552/commits/626ecdf64f0028529557a9a289785c6724940cd1
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4dce2ed8116b7f07d8cff33cd42e9c1a3dc4d104)
---
 .../editors/jetbrains/source/build_maven.py   | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/source/build_maven.py b/pkgs/applications/editors/jetbrains/source/build_maven.py
index 189ec3f49c4b..d549072cf489 100755
--- a/pkgs/applications/editors/jetbrains/source/build_maven.py
+++ b/pkgs/applications/editors/jetbrains/source/build_maven.py
@@ -1,6 +1,7 @@
 #!/usr/bin/env nix-shell
 #! nix-shell -i python3 -p python3 python3.pkgs.xmltodict
 import os
+import urllib
 from argparse import ArgumentParser
 from xmltodict import parse
 from json import dump
@@ -22,11 +23,28 @@ def ensure_is_list(x):
     return x
 
 def add_entries(sources, targets, hashes):
-    for num, artefact in enumerate(sources):
+    for artefact in sources:
+        target = None
+        base_jar_name = os.path.basename(urllib.parse.urlparse(artefact["@url"]).path)
+        for candidate in targets:
+            if candidate["@url"].endswith(base_jar_name + "!/"):
+                target = candidate
+                break
+        if target is None:
+            raise ValueError(f"Did not find target for source {artefact}")
+
+        url = artefact["@url"].removeprefix("file://$MAVEN_REPOSITORY$/")
+        if url == artefact["@url"]:
+            raise ValueError(f"Unexpected artefact URL {url}")
+
+        path = target["@url"].removeprefix("jar://$MAVEN_REPOSITORY$/").removesuffix("!/")
+        if path == target["@url"]:
+            raise ValueError(f"Unexpected target path {path}")
+
         hashes.append({
-            "url": artefact["@url"][26:],
+            "url": url,
             "hash": artefact["sha256sum"],
-            "path": targets[num]["@url"][25:-2]
+            "path": path
         })
 
 
