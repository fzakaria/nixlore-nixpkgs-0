From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] by-name: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Sat, 24 Jan 2026 19:38:07 +0000
Message-ID: <483445.patch.7ad5d4a9ee7b@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445/commits/7ad5d4a9ee7bebdf3f10c83efd3ed1485ec2dbc6
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/by-name-overlay.nix | 52 +++++++++++++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e6fe5b721556..d2695e2c98d1 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -19,6 +19,26 @@ let
     mergeAttrsList
     ;
 
+  # Folder ranges that should have enhanced defaults applied
+  # Each range is { from = "aa"; to = "az"; } (inclusive)
+  # Packages in these ranges get structuredAttrsByDefault, enableParallelBuilding
+  # and strictDeps unless explicitly set to false
+  # Starting with underscore-prefixed directories which have minimal reverse deps
+  enhancedDefaultRanges = [
+    {
+      from = "_0";
+      to = "a-";
+    }
+  ];
+
+  # Check if a shard falls within any of the enhanced default ranges
+  shardInRange =
+    shard:
+    let
+      inSingleRange = range: shard >= range.from && shard <= range.to;
+    in
+    builtins.any inSingleRange enhancedDefaultRanges;
+
   # Package files for a single shard
   # Type: String -> String -> AttrsOf Path
   namesForShard =
@@ -36,10 +56,23 @@ let
         readDir (baseDirectory + "/${shard}")
       );
 
+  # Set of shards that should have enhanced defaults
+  enhancedShards = lib.genAttrs (builtins.filter shardInRange (
+    builtins.attrNames (readDir baseDirectory)
+  )) (_: true);
+
   # The attribute set mapping names to the package files defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
   # if the overlay has to be applied multiple times
   packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
+
+  # Enhanced defaults to apply
+  enhancedDefaults = {
+    __structuredAttrs = true;
+    enableParallelBuilding = true;
+    strictDeps = true;
+  };
+
 in
 self: super:
 {
@@ -49,6 +82,23 @@ self: super:
   # and whether it's defined by this file here or `all-packages.nix`.
   # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
-  _internalCallByNamePackageFile = file: self.callPackage file { };
+  _internalCallByNamePackageFile =
+    file:
+    let
+      result = self.callPackage file { };
+      # Extract shard from path to check if enhanced
+      pathParts = lib.splitString "/" (toString file);
+      shard = builtins.elemAt pathParts (builtins.length pathParts - 3);
+      isEnhanced = enhancedShards ? ${shard};
+    in
+    # Only apply enhanced defaults to packages that use stdenv directly
+    if isEnhanced && result ? overrideAttrs then
+      result.overrideAttrs (prev: {
+        __structuredAttrs = prev.__structuredAttrs or enhancedDefaults.__structuredAttrs;
+        enableParallelBuilding = prev.enableParallelBuilding or enhancedDefaults.enableParallelBuilding;
+        strictDeps = prev.strictDeps or enhancedDefaults.strictDeps;
+      })
+    else
+      result;
 }
 // mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
