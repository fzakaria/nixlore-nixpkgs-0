From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] typstPackages: Simplify packageset creation
Date: Sun, 23 Nov 2025 17:25:45 +0000
Message-ID: <464325.patch.4cb533cb2660@nixpkgs.nixlore.dev>
In-Reply-To: <464325@nixpkgs.nixlore.dev>
References: <464325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464325/commits/4cb533cb2660e19b40e6d3be72b871738bb9c4df
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/typst-packages.nix | 83 ++++++++++++++++--------
 1 file changed, 57 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix
index f32392272d20..7f9673f5fc44 100644
--- a/pkgs/by-name/ty/typst/typst-packages.nix
+++ b/pkgs/by-name/ty/typst/typst-packages.nix
@@ -3,7 +3,6 @@
   callPackage,
   newScope,
 }:
-
 let
   toPackageName = name: version: "${name}_${lib.replaceStrings [ "." ] [ "_" ] version}";
 in
@@ -12,30 +11,62 @@ lib.makeScope newScope (
   let
     # Not public, so do not expose to the package set
     buildUniversePackage = self.callPackage ./build-universe-package.nix { typstPackages = self; };
-  in
-  lib.pipe (lib.importTOML ./typst-packages-from-universe.toml) [
-    (lib.mapAttrsToListRecursive (
-      path: packageSet:
-      let
-        # Path is always [ path version ]
-        pname = lib.head path;
-        version = lib.last path;
-      in
-      {
-        name = toPackageName pname version;
 
-        value = buildUniversePackage {
-          inherit pname version;
-          inherit (packageSpec)
-            hash
-            description
-            license
-            typstDeps
-            homepage
-            ;
-        };
-      }
-    ))
-    lib.listToAttrs
-  ]
+    # Creates a versioned package out of a name, version, and packageSpec
+    makeVersionedPackage = pname: version: packageSpec: {
+      name = toPackageName pname version;
+
+      value = buildUniversePackage {
+        inherit pname version;
+        inherit (packageSpec)
+          hash
+          description
+          license
+          typstDeps
+          homepage
+          ;
+      };
+    };
+
+    # Create a derivation for each package. This is in the format of
+    # typstPackages.${package}_version
+    versionedPackages = lib.pipe (lib.importTOML ./typst-packages-from-universe.toml) [
+      # 1. Create a list of versioned packages
+      # Only recurse 2 levels deep because the leaf attrs are the pkgspec attrs
+      (lib.mapAttrsToListRecursiveCond (path: _: (lib.length path) < 2) (
+        path: packageSpec:
+        let
+          # Path is always [ path version ]
+          pname = lib.head path;
+          version = lib.last path;
+        in
+        {
+          name = toPackageName pname version;
+          value = makeVersionedPackage pname version packageSpec;
+        }
+      ))
+      # 2. Transform the list into a flat attrset
+      lib.listToAttrs
+    ];
+
+    # Take two version strings and return the newer one
+    selectNewerVersion = v1: v2: if lib.versionOlder v1 v2 then v2 else v1;
+
+    # Select the latest version of each package to represent the
+    # unversioned derivation in the format of:
+    # typstPackages.${package}
+    latestPackages = lib.pipe (lib.importTOML ./typst-packages-from-universe.toml) [
+      # Take in the attrset of each package and all its versions
+      # Compare each version and find the latest one.
+      # Then select it from the versioned package set
+      (lib.mapAttrs (
+        pname: versions:
+        let
+          latestVersion = lib.foldl' selectNewerVersion "0.0.0" (lib.attrNames versions);
+        in
+        versionedPackages.${toPackageName pname latestVersion}
+      ))
+    ];
+  in
+  versionedPackages // latestPackages
 )
