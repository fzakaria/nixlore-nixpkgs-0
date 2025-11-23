From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] typstPackages: move universe builder to its own file
Date: Sun, 23 Nov 2025 17:25:42 +0000
Message-ID: <464325.patch.60169950cedb@nixpkgs.nixlore.dev>
In-Reply-To: <464325@nixpkgs.nixlore.dev>
References: <464325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464325/commits/60169950cedbe515d57f45534117d25f4a23eda1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ty/typst/build-universe-package.nix       | 32 +++++++++++++++++
 pkgs/by-name/ty/typst/typst-packages.nix      | 36 +++++--------------
 2 files changed, 41 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/ty/typst/build-universe-package.nix

diff --git a/pkgs/by-name/ty/typst/build-universe-package.nix b/pkgs/by-name/ty/typst/build-universe-package.nix
new file mode 100644
index 000000000000..0a399e044d35
--- /dev/null
+++ b/pkgs/by-name/ty/typst/build-universe-package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildTypstPackage,
+  fetchzip,
+  # typstPackages from within the scope
+  packages,
+  hash,
+  description,
+  license,
+  typstDeps,
+  homepage ? null,
+}:
+buildTypstPackage (finalAttrs: {
+  inherit pname version;
+
+  src = fetchzip {
+    inherit hash;
+    url = "https://packages.typst.org/preview/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    stripRoot = false;
+  };
+
+  typstDeps = builtins.filter (x: x != null) (
+    lib.map (d: (lib.attrsets.attrByPath [ d ] null packages)) typstDeps
+  );
+
+  meta = {
+    inherit description;
+    maintainers = with lib.maintainers; [ cherrypiejam ];
+    license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) license;
+  }
+  // (if homepage != null then { inherit homepage; } else { });
+})
diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix
index fbad5ec206c1..841c44143de3 100644
--- a/pkgs/by-name/ty/typst/typst-packages.nix
+++ b/pkgs/by-name/ty/typst/typst-packages.nix
@@ -16,33 +16,15 @@ lib.makeScope newScope (
       subPackageSet: version: packageSpec:
       subPackageSet
       // {
-        ${toPackageName pname version} = self.callPackage (
-          {
-            lib,
-            buildTypstPackage,
-            fetchzip,
-          }:
-          buildTypstPackage (finalAttrs: {
-            inherit pname version;
-
-            src = fetchzip {
-              inherit (packageSpec) hash;
-              url = "https://packages.typst.org/preview/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-              stripRoot = false;
-            };
-
-            typstDeps = builtins.filter (x: x != null) (
-              lib.map (d: (lib.attrsets.attrByPath [ d ] null self)) packageSpec.typstDeps
-            );
-
-            meta = {
-              inherit (packageSpec) description;
-              maintainers = with lib.maintainers; [ cherrypiejam ];
-              license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) packageSpec.license;
-            }
-            // (if packageSpec ? "homepage" then { inherit (packageSpec) homepage; } else { });
-          })
-        ) { };
+        ${toPackageName pname version} = self.callPackage ./build-universe-package.nix {
+          inherit (packageSpec)
+            hash
+            description
+            license
+            typstDeps
+            homepage
+            ;
+        };
       }
     ) { } versionSet)
     // {
