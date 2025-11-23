From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] typstPackages: Simplify the building expression
Date: Sun, 23 Nov 2025 17:25:44 +0000
Message-ID: <464325.patch.86f28f3ab70d@nixpkgs.nixlore.dev>
In-Reply-To: <464325@nixpkgs.nixlore.dev>
References: <464325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464325/commits/86f28f3ab70ddfcc4cb8f1f8d7197180ea192244
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/typst-packages.nix | 28 +++++++++++++-----------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix
index d8424763c1b5..f32392272d20 100644
--- a/pkgs/by-name/ty/typst/typst-packages.nix
+++ b/pkgs/by-name/ty/typst/typst-packages.nix
@@ -13,14 +13,18 @@ lib.makeScope newScope (
     # Not public, so do not expose to the package set
     buildUniversePackage = self.callPackage ./build-universe-package.nix { typstPackages = self; };
   in
-  lib.foldlAttrs (
-    packageSet: pname: versionSet:
-    packageSet
-    // (lib.foldlAttrs (
-      subPackageSet: version: packageSpec:
-      subPackageSet
-      // {
-        ${toPackageName pname version} = buildUniversePackage {
+  lib.pipe (lib.importTOML ./typst-packages-from-universe.toml) [
+    (lib.mapAttrsToListRecursive (
+      path: packageSet:
+      let
+        # Path is always [ path version ]
+        pname = lib.head path;
+        version = lib.last path;
+      in
+      {
+        name = toPackageName pname version;
+
+        value = buildUniversePackage {
           inherit pname version;
           inherit (packageSpec)
             hash
@@ -31,9 +35,7 @@ lib.makeScope newScope (
             ;
         };
       }
-    ) { } versionSet)
-    // {
-      ${pname} = self.${toPackageName pname (lib.last (lib.attrNames versionSet))};
-    }
-  ) { } (lib.importTOML ./typst-packages-from-universe.toml)
+    ))
+    lib.listToAttrs
+  ]
 )
