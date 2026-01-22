From: "Mikalai Seva" <mikalai.seva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: re-export missing builtins in lib
Date: Thu, 22 Jan 2026 16:33:16 +0000
Message-ID: <482743.patch.cb9cd986c90c@nixpkgs.nixlore.dev>
In-Reply-To: <482743@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743/commits/cb9cd986c90c35fc4888b06bc0d36a06d408956e
X-GitHub-Login: overby-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #369215
---
 lib/default.nix    | 26 +++++++++++++++++++++++++-
 lib/filesystem.nix |  5 +++++
 lib/sources.nix    |  2 ++
 lib/trivial.nix    |  4 ++++
 lib/versions.nix   |  2 ++
 5 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 661f76bed0ef..57626ca25291 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -105,6 +105,22 @@ let
       # network
       network = callLibs ./network;
 
+      inherit (builtins)
+        getContext
+        hasContext
+        convertHash
+        hashString
+        hasFile
+        parseDrvName
+        placeholder
+        fromJSON
+        fromTOML
+        toFile
+        toJSON
+        toString
+        toXML
+        tryEval
+        ;
       inherit (self.trivial)
         id
         const
@@ -112,6 +128,8 @@ let
         concat
         "or"
         and
+        mul
+        div
         xor
         bitAnd
         bitOr
@@ -163,6 +181,8 @@ let
         pathExists
         genericClosure
         readFile
+        ceil
+        floor
         ;
       inherit (self.fixedPoints)
         fix
@@ -326,7 +346,6 @@ let
         escape
         escapeShellArg
         escapeShellArgs
-        isPath
         isStorePath
         isStringLike
         isValidPosixName
@@ -419,6 +438,9 @@ let
         pathType
         pathIsDirectory
         pathIsRegularFile
+        baseNameOf
+        dirOf
+        isPath
         packagesFromDirectoryRecursive
         ;
       inherit (self.sources)
@@ -433,6 +455,7 @@ let
         pathIsGitRepo
         revOrTag
         repoRevToName
+        filterSource
         ;
       inherit (self.modules)
         evalModules
@@ -563,6 +586,7 @@ let
         imap
         ;
       inherit (self.versions)
+        compareVersions
         splitVersion
         ;
       inherit (self.network.ipv6)
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index acc47cd5efdb..7063abfe2079 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -25,6 +25,11 @@ let
 in
 
 {
+  inherit (builtins)
+    baseNameOf
+    dirOf
+    isPath
+    ;
 
   /**
     The type of a path. The path needs to exist and be accessible.
diff --git a/lib/sources.nix b/lib/sources.nix
index 2936962c2de1..c99f2c265086 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -529,4 +529,6 @@ in
 
     trace
     ;
+
+  inherit (builtins) filterSource;
 }
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 45a8ec9169f5..f351fb572fbc 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -27,6 +27,8 @@ in
     isFloat
     add
     sub
+    mul
+    div
     lessThan
     seq
     deepSeq
@@ -34,6 +36,8 @@ in
     bitAnd
     bitOr
     bitXor
+    ceil
+    floor
     ;
 
   ## Simple (higher order) functions
diff --git a/lib/versions.nix b/lib/versions.nix
index 2355655f179a..0073c5669743 100644
--- a/lib/versions.nix
+++ b/lib/versions.nix
@@ -3,6 +3,8 @@
 
 rec {
 
+  inherit (builtins) compareVersions;
+
   /**
     Break a version string into its component parts.
 
