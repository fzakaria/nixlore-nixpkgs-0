From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] by-name: progressively extend defaults
Date: Sat, 24 Jan 2026 14:57:47 +0000
Message-ID: <483378.patch.3490c771b3f7@nixpkgs.nixlore.dev>
In-Reply-To: <483378@nixpkgs.nixlore.dev>
References: <483378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483378/commits/3490c771b3f7518c2612dbb7549e386e527642df
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/by-name-overlay.nix | 51 +++++++++++++++++++++++++++++-
 1 file changed, 50 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e6fe5b721556..111c7f944fbb 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -19,6 +19,25 @@ let
     mergeAttrsList
     ;
 
+  # Folder ranges that should have enhanced defaults applied
+  # Each range is { from = "aa"; to = "az"; } (inclusive)
+  # Packages in these ranges get structuredAttrsByDefault and enableParallelBuilding
+  # unless explicitly set to false
+  enhancedDefaultRanges = [
+    {
+      from = "aa";
+      to = "aa";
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
@@ -36,10 +55,23 @@ let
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
+  # Enhanced defaults to apply (same as config.* options)
+  enhancedDefaults = {
+    __structuredAttrs = true;
+    enableParallelBuilding = true;
+    strictDeps = true;
+  };
+
 in
 self: super:
 {
@@ -49,6 +81,23 @@ self: super:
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
