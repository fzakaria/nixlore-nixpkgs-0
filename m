From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] by-name: add capability for package sets
Date: Fri, 23 Jan 2026 17:55:45 +0000
Message-ID: <483128.patch.46d961c8b467@nixpkgs.nixlore.dev>
In-Reply-To: <483128@nixpkgs.nixlore.dev>
References: <483128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483128/commits/46d961c8b4670f3f9c110308652a318398db372e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is currently very unperformant, not sure if it can be done better
---
 pkgs/top-level/by-name-overlay.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e6fe5b721556..ecf763574dc0 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -32,14 +32,24 @@ let
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
       { }
     else
-      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
-        readDir (baseDirectory + "/${shard}")
-      );
+      lib.updateManyAttrsByPath (lib.mapAttrsToList (name: _: {
+        path = lib.splitString "." name;
+        update = _: baseDirectory + "/${shard}/${name}/package.nix";
+      }) (readDir (baseDirectory + "/${shard}"))) { };
+
+  topLevelNamesForShard = shard: type: lib.filterAttrs (_: lib.isPath) (namesForShard shard type);
+
+  secondLevelNamesForShard =
+    shard: type:
+    lib.mapAttrs (_: lib.filterAttrs (_: lib.isPath)) (
+      lib.filterAttrs (_: lib.isAttrs) (namesForShard shard type)
+    );
 
   # The attribute set mapping names to the package files defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
   # if the overlay has to be applied multiple times
-  packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
+  packageFiles = mergeAttrsList (mapAttrsToList topLevelNamesForShard (readDir baseDirectory));
+  packageSetFiles = mergeAttrsList (mapAttrsToList secondLevelNamesForShard (readDir baseDirectory));
 in
 self: super:
 {
@@ -52,3 +62,11 @@ self: super:
   _internalCallByNamePackageFile = file: self.callPackage file { };
 }
 // mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
+// mapAttrs (
+  _: setattrs:
+  (lib.recurseIntoAttrs (
+    lib.makeScope self.newScope (
+      setself: (mapAttrs (name: path: setself.callPackage path { }) setattrs)
+    )
+  ))
+) packageSetFiles
