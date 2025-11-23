From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] pkgs/by-name: add pin syntax
Date: Sun, 23 Nov 2025 21:57:42 +0000
Message-ID: <464396.patch.58b5c1b4d978@nixpkgs.nixlore.dev>
In-Reply-To: <464396@nixpkgs.nixlore.dev>
References: <464396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464396/commits/58b5c1b4d9788539b26bb652dcd5bdd3be6b9a23
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/by-name-overlay.nix | 32 +++++++++++++++---------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e6fe5b721556..69bedf15348b 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -19,7 +19,7 @@ let
     mergeAttrsList
     ;
 
-  # Package files for a single shard
+  # Package directories for a single shard
   # Type: String -> String -> AttrsOf Path
   namesForShard =
     shard: type:
@@ -32,23 +32,23 @@ let
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
       { }
     else
-      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
-        readDir (baseDirectory + "/${shard}")
-      );
+      mapAttrs (name: _: baseDirectory + "/${shard}/${name}") (readDir (baseDirectory + "/${shard}"));
 
   # The attribute set mapping names to the package files defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
   # if the overlay has to be applied multiple times
-  packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
+  packageDirectories = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
 in
-self: super:
-{
-  # This attribute is necessary to allow CI to ensure that all packages defined in `pkgs/by-name`
-  # don't have an overriding definition in `all-packages.nix` with an empty (`{ }`) second `callPackage` argument.
-  # It achieves that with an overlay that modifies both `callPackage` and this attribute to signal whether `callPackage` is used
-  # and whether it's defined by this file here or `all-packages.nix`.
-  # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
-  # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
-  _internalCallByNamePackageFile = file: self.callPackage file { };
-}
-// mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
+final: prev:
+mapAttrs (
+  _: packageDirectory:
+  if lib.pathExists (packageDirectory + "/pins.nix") then
+    final.callPackage (packageDirectory + "/package.nix") (
+      lib.removeAttrs (final.callPackage (packageDirectory + "/pins.nix") { }) [
+        "override"
+        "overrideDerivation"
+      ]
+    )
+  else
+    final.callPackage (packageDirectory + "/package.nix") { }
+) packageDirectories
