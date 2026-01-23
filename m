From: "Niclas Overby" <niclas@overby.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: re-export missing pure builtins in lib
Date: Fri, 23 Jan 2026 10:34:34 +0000
Message-ID: <483020.patch.7b16ea8b4e37@nixpkgs.nixlore.dev>
In-Reply-To: <483020@nixpkgs.nixlore.dev>
References: <483020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483020/commits/7b16ea8b4e3745f801af9e1258ec23776e722b7b
X-GitHub-Login: overby-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix     | 21 +++++++++++++++++++--
 lib/derivations.nix |  5 +++++
 lib/filesystem.nix  |  6 ++++++
 lib/flakes.nix      | 12 ++++++++++++
 lib/strings.nix     |  1 +
 5 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 lib/flakes.nix

diff --git a/lib/default.nix b/lib/default.nix
index 1bfd5b9ac8b1..15949d1cdf36 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -105,12 +105,14 @@ let
       # network
       network = callLibs ./network;
 
+      # flakes
+      flakes = callLibs ./flakes.nix;
+
       inherit (builtins)
         getContext
         hasContext
         convertHash
         hashString
-        hasFile
         parseDrvName
         placeholder
         fromJSON
@@ -391,6 +393,8 @@ let
         toInt
         toIntBase10
         fileContents
+        appendContext
+        unsafeDiscardStringContext
         ;
       inherit (self.stringsWithDeps)
         textClosureList
@@ -415,7 +419,13 @@ let
         renameCrossIndexTo
         mapCrossIndex
         ;
-      inherit (self.derivations) lazyDerivation optionalDrvAttr warnOnInstantiate;
+      inherit (self.derivations)
+        lazyDerivation
+        optionalDrvAttr
+        warnOnInstantiate
+        addDrvOutputDependencies
+        unsafeDiscardOutputDependency
+        ;
       inherit (self.generators) mkLuaInline;
       inherit (self.meta)
         addMetaAttrs
@@ -443,6 +453,9 @@ let
         dirOf
         isPath
         packagesFromDirectoryRecursive
+        hashFile
+        readDir
+        readFileType
         ;
       inherit (self.sources)
         cleanSourceFilter
@@ -593,6 +606,10 @@ let
       inherit (self.network.ipv6)
         mkEUI64Suffix
         ;
+      inherit (self.flakes)
+        parseFlakeRef
+        flakeRefToString
+        ;
     }
   );
 in
diff --git a/lib/derivations.nix b/lib/derivations.nix
index da5621c8f0b3..b092bd3b6f98 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -21,6 +21,11 @@ let
     if pkg ? meta.position && isString pkg.meta.position then "${prefix}${pkg.meta.position}" else "";
 in
 {
+  inherit (builtins)
+    addDrvOutputDependencies
+    unsafeDiscardOutputDependency
+    ;
+
   /**
     Restrict a derivation to a predictable set of attribute names, so
     that the returned attrset is not strict in the actual derivation,
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 7063abfe2079..98a8862d60b8 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -31,6 +31,12 @@ in
     isPath
     ;
 
+  inherit (builtins)
+    readDir
+    readFileType
+    hashFile
+    ;
+
   /**
     The type of a path. The path needs to exist and be accessible.
     The result is either `"directory"` for a directory, `"regular"` for a
diff --git a/lib/flakes.nix b/lib/flakes.nix
new file mode 100644
index 000000000000..755f75b3ebb6
--- /dev/null
+++ b/lib/flakes.nix
@@ -0,0 +1,12 @@
+/**
+  Flake operations.
+*/
+{ lib }:
+{
+
+  inherit (builtins)
+    parseFlakeRef
+    flakeRefToString
+    ;
+
+}
diff --git a/lib/strings.nix b/lib/strings.nix
index cd0027e1a165..3e7f16b48af0 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -39,6 +39,7 @@ rec {
     toJSON
     typeOf
     unsafeDiscardStringContext
+    appendContext
     ;
 
   /**
