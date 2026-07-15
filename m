From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] symlinkJoin: move function to higher scope
Date: Wed, 15 Jul 2026 02:09:37 +0000
Message-ID: <542035.patch.9e680274fe07@nixpkgs.nixlore.dev>
In-Reply-To: <542035@nixpkgs.nixlore.dev>
References: <542035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542035/commits/9e680274fe07ab7ea6e4bd28eac802d9fd236856
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 8ae8c197eee6..6f00e34f6a7b 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -538,6 +538,19 @@ rec {
     ];
 
     extendDrvArgs =
+      let
+        mapPaths =
+          f:
+          map (
+            path:
+            if path == null then
+              null
+            else if isList path then
+              mapPaths f path
+            else
+              f path
+          );
+      in
       finalAttrs:
       args@{
         name ?
@@ -560,19 +573,6 @@ rec {
 
           Ensure that the path starts with / and specifies path to the subdirectory.
         '';
-      let
-        mapPaths =
-          f:
-          map (
-            path:
-            if path == null then
-              null
-            else if isList path then
-              mapPaths f path
-            else
-              f path
-          );
-      in
       {
         enableParallelBuilding = true;
         inherit name allowSubstitutes preferLocalBuild;
