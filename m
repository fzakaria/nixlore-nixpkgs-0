From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] typstPackages: Move recurseIntoAttrs to all-packages
Date: Sun, 23 Nov 2025 17:25:41 +0000
Message-ID: <464325.patch.057a0e1fb3ee@nixpkgs.nixlore.dev>
In-Reply-To: <464325@nixpkgs.nixlore.dev>
References: <464325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464325/commits/057a0e1fb3ee82e56e5bc40933d76cf8a68e1211
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This simplifies the in-derivation logic
---
 pkgs/by-name/ty/typst/typst-packages.nix | 74 ++++++++++++------------
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 37 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix
index 382aed587283..fbad5ec206c1 100644
--- a/pkgs/by-name/ty/typst/typst-packages.nix
+++ b/pkgs/by-name/ty/typst/typst-packages.nix
@@ -9,46 +9,44 @@ let
 in
 lib.makeScope newScope (
   self:
-  lib.recurseIntoAttrs (
-    lib.foldlAttrs (
-      packageSet: pname: versionSet:
-      packageSet
-      // (lib.foldlAttrs (
-        subPackageSet: version: packageSpec:
-        subPackageSet
-        // {
-          ${toPackageName pname version} = self.callPackage (
-            {
-              lib,
-              buildTypstPackage,
-              fetchzip,
-            }:
-            buildTypstPackage (finalAttrs: {
-              inherit pname version;
+  lib.foldlAttrs (
+    packageSet: pname: versionSet:
+    packageSet
+    // (lib.foldlAttrs (
+      subPackageSet: version: packageSpec:
+      subPackageSet
+      // {
+        ${toPackageName pname version} = self.callPackage (
+          {
+            lib,
+            buildTypstPackage,
+            fetchzip,
+          }:
+          buildTypstPackage (finalAttrs: {
+            inherit pname version;
 
-              src = fetchzip {
-                inherit (packageSpec) hash;
-                url = "https://packages.typst.org/preview/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-                stripRoot = false;
-              };
+            src = fetchzip {
+              inherit (packageSpec) hash;
+              url = "https://packages.typst.org/preview/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+              stripRoot = false;
+            };
 
-              typstDeps = builtins.filter (x: x != null) (
-                lib.map (d: (lib.attrsets.attrByPath [ d ] null self)) packageSpec.typstDeps
-              );
+            typstDeps = builtins.filter (x: x != null) (
+              lib.map (d: (lib.attrsets.attrByPath [ d ] null self)) packageSpec.typstDeps
+            );
 
-              meta = {
-                inherit (packageSpec) description;
-                maintainers = with lib.maintainers; [ cherrypiejam ];
-                license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) packageSpec.license;
-              }
-              // (if packageSpec ? "homepage" then { inherit (packageSpec) homepage; } else { });
-            })
-          ) { };
-        }
-      ) { } versionSet)
-      // {
-        ${pname} = self.${toPackageName pname (lib.last (lib.attrNames versionSet))};
+            meta = {
+              inherit (packageSpec) description;
+              maintainers = with lib.maintainers; [ cherrypiejam ];
+              license = lib.map (lib.flip lib.getAttr lib.licensesSpdx) packageSpec.license;
+            }
+            // (if packageSpec ? "homepage" then { inherit (packageSpec) homepage; } else { });
+          })
+        ) { };
       }
-    ) { } (lib.importTOML ./typst-packages-from-universe.toml)
-  )
+    ) { } versionSet)
+    // {
+      ${pname} = self.${toPackageName pname (lib.last (lib.attrNames versionSet))};
+    }
+  ) { } (lib.importTOML ./typst-packages-from-universe.toml)
 )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52e3564b51b3..594bb122fbcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12413,7 +12413,7 @@ with pkgs;
 
   buildTypstPackage = callPackage ../build-support/build-typst-package.nix { };
 
-  typstPackages = typst.packages;
+  typstPackages = recurseIntoAttrs typst.packages;
 
   ueberzug = with python3Packages; toPythonApplication ueberzug;
 
