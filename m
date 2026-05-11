From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] fetchzip: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:57 +0000
Message-ID: <519141.patch.10c7c592b35e@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/10c7c592b35e933dea7c857ae9beee29e51ea534
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4878ece47f76..05aa86fa84c6 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -13,8 +13,15 @@
   unzip,
   glibcLocalesUtf8,
 }:
-
-lib.extendMkDerivation {
+let
+  inherit (lib)
+    extendMkDerivation
+    head
+    optionals
+    warn
+    ;
+in
+extendMkDerivation {
   constructDrv = fetchurl;
 
   excludeDrvArgNames = [
@@ -30,7 +37,7 @@ lib.extendMkDerivation {
     {
       url ? "",
       urls ? [ ],
-      name ? repoRevToNameMaybe (if url != "" then url else builtins.head urls) null "unpacked",
+      name ? repoRevToNameMaybe (if url != "" then url else head urls) null "unpacked",
       nativeBuildInputs ? [ ],
       postFetch ? "",
       extraPostFetch ? "",
@@ -56,7 +63,7 @@ lib.extendMkDerivation {
         if finalAttrs.extension != null then
           "download.${finalAttrs.extension}"
         else
-          baseNameOf (if url != "" then url else builtins.head urls);
+          baseNameOf (if url != "" then url else head urls);
     in
 
     {
@@ -69,7 +76,7 @@ lib.extendMkDerivation {
       # UTF-8 aware locale:
       #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
       nativeBuildInputs =
-        lib.optionals withUnzip [
+        optionals withUnzip [
           unzip
           glibcLocalesUtf8
         ]
@@ -108,7 +115,7 @@ lib.extendMkDerivation {
         ${postFetch}
         ${
           if extraPostFetch != "" then
-            lib.warn "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub' or 'fetchFromGitLab'." extraPostFetch
+            warn "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub' or 'fetchFromGitLab'." extraPostFetch
           else
             extraPostFetch
         }
