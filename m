From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] fetchgit: expose resolveNullableFetchGit for fetchFromGitProvider
Date: Sat, 15 Nov 2025 20:12:31 +0000
Message-ID: <462034.patch.136f59b5327c@nixpkgs.nixlore.dev>
In-Reply-To: <462034@nixpkgs.nixlore.dev>
References: <462034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462034/commits/136f59b5327c14332713b9e79b3fcff587d53252
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgit/default.nix | 41 +++++++++++++++++++++++--
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 40b1ef372f5a..2ac1d6388191 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -36,8 +36,33 @@ let
       "HEAD";
 
   hasColonInfix = lib.hasInfix ":";
-in
 
+  resolveNullableFetchGitArgs =
+    finalAttrs:
+    {
+      deepClone,
+      fetchTags,
+      leaveDotGit,
+      rootDir,
+      sparseCheckout,
+      ...
+    }:
+    {
+      leaveDotGit =
+        if leaveDotGit != null then
+          assert fetchTags -> leaveDotGit;
+          assert rootDir != "" -> !leaveDotGit;
+          leaveDotGit
+        else
+          deepClone || fetchTags;
+      sparseCheckout =
+        let
+          default = lib.optional (finalAttrs.rootDir != "") finalAttrs.rootDir;
+        in
+        lib.defaultTo default sparseCheckout;
+    };
+
+in
 lib.makeOverridable (
   lib.extendMkDerivation {
     calculateExpectDrvArgs = true;
@@ -142,6 +167,15 @@ lib.makeOverridable (
         in
 
         derivationArgs
+        // resolveNullableFetchGitArgs finalAttrs {
+          inherit
+            deepClone
+            fetchTags
+            leaveDotGit
+            rootDir
+            sparseCheckout
+            ;
+        }
         // {
           __structuredAttrs = true;
 
@@ -285,5 +319,8 @@ lib.makeOverridable (
   }
 )
 // {
-  inherit getRevWithTag;
+  inherit
+    getRevWithTag
+    resolveNullableFetchGitArgs
+    ;
 }
