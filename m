From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts/update-typst-packages.py: Skip packages that cannot be found in the registry
Date: Mon, 22 Sep 2025 20:38:13 +0000
Message-ID: <445325.patch.8c478a8d0fda@nixpkgs.nixlore.dev>
In-Reply-To: <445325@nixpkgs.nixlore.dev>
References: <445325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445325/commits/8c478a8d0fda1e45f4d0da8fa5457b9644f6dcbe
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-typst-packages.py | 35 ++++++++++++++------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/maintainers/scripts/update-typst-packages.py b/maintainers/scripts/update-typst-packages.py
index 2264f97d7706..f7b05dae7203 100755
--- a/maintainers/scripts/update-typst-packages.py
+++ b/maintainers/scripts/update-typst-packages.py
@@ -78,7 +78,14 @@ class TypstPackage:
             "nix-command",
         ]
         result = subprocess.run(cmd + [url], capture_output=True, text=True)
-        hash = re.search(r"hash\s+\'(sha256-.{44})\'", result.stderr).groups()[0]
+        # We currently rely on Typst Universe's github repository to
+        # track package dependencies. However, there might be an
+        # inconsistency between the registry and the repository. We
+        # skip packages that cannot be fetched from the registry.
+        if re.search(r"error: unable to download", result.stderr):
+            return url, None
+        else:
+            hash = re.search(r"hash\s+\'(sha256-.{44})\'", result.stderr).groups()[0]
         return url, hash
 
     def to_name_full(self):
@@ -86,10 +93,14 @@ class TypstPackage:
 
     def to_attrs(self):
         deps = set()
-        excludes = list(map(
-            lambda e: os.path.join(self.path, e),
-            self.meta["package"]["exclude"] if "exclude" in self.meta["package"] else [],
-        ))
+        excludes = list(
+            map(
+                lambda e: os.path.join(self.path, e),
+                self.meta["package"]["exclude"]
+                if "exclude" in self.meta["package"]
+                else [],
+            )
+        )
         for root, _, files in os.walk(self.path):
             for file in filter(lambda f: f.split(".")[-1] == "typ", files):
                 file_path = os.path.join(root, file)
@@ -110,6 +121,9 @@ class TypstPackage:
         )
         source_url, source_hash = self.source()
 
+        if not source_hash:
+            return None
+
         return dict(
             url=source_url,
             hash=source_hash,
@@ -152,11 +166,12 @@ def generate_typst_packages(preview_dir, output_file):
         def generate_package(pname, package_subtree):
             sorted_keys = sorted(package_subtree.keys(), key=Version, reverse=True)
             print(f"Generating metadata for {pname}")
-            return {
-                pname: OrderedDict(
-                    (k, package_subtree[k].to_attrs()) for k in sorted_keys
-                )
-            }
+            version_set = OrderedDict(
+                (k, a)
+                for k, a in [(k, package_subtree[k].to_attrs()) for k in sorted_keys]
+                if a is not None
+            )
+            return {pname: version_set} if len(version_set) > 0 else {}
 
         with concurrent.futures.ThreadPoolExecutor(max_workers=100) as executor:
             sorted_packages = sorted(package_tree.items(), key=lambda x: x[0])
