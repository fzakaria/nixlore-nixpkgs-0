From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers/scripts/update-typst-packages: scan published tarball for dependencies
Date: Tue, 01 Dec 2026 21:08:53 +0000
Message-ID: <596281.patch.43abc72e1243@nixpkgs.nixlore.dev>
In-Reply-To: <596281@nixpkgs.nixlore.dev>
References: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281/commits/43abc72e12435999a002cbd3317d1f60f9ef5b68
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, we collect dependencies from the typst/packages repository.
This unfortunately causes us to also care about and look at files that don't
show up in the registry at all, and e.g. imports from tests and examples are
sometimes recorded as dependencies, especially because our current `excludes`
filter is not perfect.
Instead of looking at the git repo itself, we can use the registry tarball
(which we already download for the hash, how convenient!) and scan that
instead. The registry applies `exclude` and `.ignore` itself, so we can
drop our hand-rolled exclude handling.

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Idae687227cb2bf8a1dcc4fc5a2ef25a36a6a6964
---
 maintainers/scripts/update-typst-packages.py | 42 +++++++++-----------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/maintainers/scripts/update-typst-packages.py b/maintainers/scripts/update-typst-packages.py
index f7b05dae7203..610096b329a3 100755
--- a/maintainers/scripts/update-typst-packages.py
+++ b/maintainers/scripts/update-typst-packages.py
@@ -5,6 +5,7 @@
 
 import os
 import re
+import json
 import tomli
 import tomli_w
 import subprocess
@@ -70,6 +71,7 @@ class TypstPackage:
             "nix",
             "store",
             "prefetch-file",
+            "--json",
             "--unpack",
             "--hash-type",
             "sha256",
@@ -79,34 +81,30 @@ class TypstPackage:
         ]
         result = subprocess.run(cmd + [url], capture_output=True, text=True)
         # We currently rely on Typst Universe's github repository to
-        # track package dependencies. However, there might be an
-        # inconsistency between the registry and the repository. We
-        # skip packages that cannot be fetched from the registry.
+        # track packages. However, there might be an inconsistency
+        # between the registry and the repository. We skip packages
+        # that cannot be fetched from the registry.
         if re.search(r"error: unable to download", result.stderr):
-            return url, None
-        else:
-            hash = re.search(r"hash\s+\'(sha256-.{44})\'", result.stderr).groups()[0]
-        return url, hash
+            return url, None, None
+        result.check_returncode()
+        prefetched = json.loads(result.stdout)
+        return url, prefetched["hash"], prefetched["storePath"]
 
     def to_name_full(self):
         return self.package_name_full(self.pname, self.version)
 
     def to_attrs(self):
+        source_url, source_hash, source_path = self.source()
+
+        if not source_hash:
+            return None
+
+        # Scan the published tarball rather than the repository checkout,
+        # so that files dropped by `exclude` or `.ignore` are not considered.
         deps = set()
-        excludes = list(
-            map(
-                lambda e: os.path.join(self.path, e),
-                self.meta["package"]["exclude"]
-                if "exclude" in self.meta["package"]
-                else [],
-            )
-        )
-        for root, _, files in os.walk(self.path):
+        for root, _, files in os.walk(source_path):
             for file in filter(lambda f: f.split(".")[-1] == "typ", files):
-                file_path = os.path.join(root, file)
-                if file_path in excludes:
-                    continue
-                with open(file_path, "r") as f:
+                with open(os.path.join(root, file), "r") as f:
                     deps.update(
                         set(
                             re.findall(
@@ -119,10 +117,6 @@ class TypstPackage:
         self.deps = list(
             filter(lambda p: p[0] != self.pname or p[1] != self.version, deps)
         )
-        source_url, source_hash = self.source()
-
-        if not source_hash:
-            return None
 
         return dict(
             url=source_url,
