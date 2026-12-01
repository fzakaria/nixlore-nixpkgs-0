From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers/scripts/update-typst-packages: fail on dependency cycles
Date: Tue, 01 Dec 2026 21:08:54 +0000
Message-ID: <596281.patch.56660ef2b3bd@nixpkgs.nixlore.dev>
In-Reply-To: <596281@nixpkgs.nixlore.dev>
References: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281/commits/56660ef2b3bdfd9db5c5c9e47a58f6c1ca6eb531
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ie2cb0a57a330b8758ce58e7cc314d7486a6a6964
---
 maintainers/scripts/update-typst-packages.py | 65 +++++++++++++-------
 1 file changed, 42 insertions(+), 23 deletions(-)

diff --git a/maintainers/scripts/update-typst-packages.py b/maintainers/scripts/update-typst-packages.py
index 610096b329a3..38be1cdc5dce 100755
--- a/maintainers/scripts/update-typst-packages.py
+++ b/maintainers/scripts/update-typst-packages.py
@@ -17,6 +17,7 @@ from string import punctuation
 from packaging.version import Version
 from urllib import request
 from collections import OrderedDict
+from graphlib import TopologicalSorter, CycleError
 
 
 class TypstPackage:
@@ -130,6 +131,19 @@ class TypstPackage:
         ) | (dict(homepage=self.repo) if self.repo else dict())
 
 
+def find_dependency_cycle(packages):
+    graph = {
+        TypstPackage.package_name_full(pname, version): attrs["typstDeps"]
+        for pname, versions in packages.items()
+        for version, attrs in versions.items()
+    }
+    try:
+        TopologicalSorter(graph).prepare()
+    except CycleError as e:
+        return e.args[1]
+    return None
+
+
 def generate_typst_packages(preview_dir, output_file):
     package_tree = dict()
 
@@ -155,30 +169,35 @@ def generate_typst_packages(preview_dir, output_file):
                 except tomli.TOMLDecodeError:
                     print("Invalid typst.toml:", package_version_dir)
 
-    with open(output_file, "wb") as typst_packages:
+    def generate_package(pname, package_subtree):
+        sorted_keys = sorted(package_subtree.keys(), key=Version, reverse=True)
+        print(f"Generating metadata for {pname}")
+        version_set = OrderedDict(
+            (k, a)
+            for k, a in [(k, package_subtree[k].to_attrs()) for k in sorted_keys]
+            if a is not None
+        )
+        return {pname: version_set} if len(version_set) > 0 else {}
+
+    with concurrent.futures.ThreadPoolExecutor(max_workers=100) as executor:
+        sorted_packages = sorted(package_tree.items(), key=lambda x: x[0])
+        futures = list()
+        for pname, psubtree in sorted_packages:
+            futures.append(executor.submit(generate_package, pname, psubtree))
+        packages = OrderedDict(
+            (package, subtree)
+            for future in futures
+            for package, subtree in future.result().items()
+        )
 
-        def generate_package(pname, package_subtree):
-            sorted_keys = sorted(package_subtree.keys(), key=Version, reverse=True)
-            print(f"Generating metadata for {pname}")
-            version_set = OrderedDict(
-                (k, a)
-                for k, a in [(k, package_subtree[k].to_attrs()) for k in sorted_keys]
-                if a is not None
-            )
-            return {pname: version_set} if len(version_set) > 0 else {}
-
-        with concurrent.futures.ThreadPoolExecutor(max_workers=100) as executor:
-            sorted_packages = sorted(package_tree.items(), key=lambda x: x[0])
-            futures = list()
-            for pname, psubtree in sorted_packages:
-                futures.append(executor.submit(generate_package, pname, psubtree))
-            packages = OrderedDict(
-                (package, subtree)
-                for future in futures
-                for package, subtree in future.result().items()
-            )
-            print(f"Writing metadata... to {output_file}")
-            tomli_w.dump(packages, typst_packages)
+    cycle = find_dependency_cycle(packages)
+    if cycle:
+        print("Dependency cycle detected:", " -> ".join(cycle))
+        exit(1)
+
+    print(f"Writing metadata... to {output_file}")
+    with open(output_file, "wb") as typst_packages:
+        tomli_w.dump(packages, typst_packages)
 
 
 def main(args):
