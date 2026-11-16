From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] pkgs/fetchzip: inherit lib functions and builtins
Date: Mon, 16 Nov 2026 14:53:04 +0000
Message-ID: <589054.patch.298199530edd@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/298199530edd653714f19360ecd334f1cd65a300
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4878ece47f76..3e32ede2fd11 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -14,6 +14,10 @@
   glibcLocalesUtf8,
 }:
 
+let
+  inherit (lib) head optionals warn;
+in
+
 lib.extendMkDerivation {
   constructDrv = fetchurl;
 
@@ -30,7 +34,7 @@ lib.extendMkDerivation {
     {
       url ? "",
       urls ? [ ],
-      name ? repoRevToNameMaybe (if url != "" then url else builtins.head urls) null "unpacked",
+      name ? repoRevToNameMaybe (if url != "" then url else head urls) null "unpacked",
       nativeBuildInputs ? [ ],
       postFetch ? "",
       extraPostFetch ? "",
@@ -56,7 +60,7 @@ lib.extendMkDerivation {
         if finalAttrs.extension != null then
           "download.${finalAttrs.extension}"
         else
-          baseNameOf (if url != "" then url else builtins.head urls);
+          baseNameOf (if url != "" then url else head urls);
     in
 
     {
@@ -69,7 +73,7 @@ lib.extendMkDerivation {
       # UTF-8 aware locale:
       #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
       nativeBuildInputs =
-        lib.optionals withUnzip [
+        optionals withUnzip [
           unzip
           glibcLocalesUtf8
         ]
@@ -108,7 +112,7 @@ lib.extendMkDerivation {
         ${postFetch}
         ${
           if extraPostFetch != "" then
-            lib.warn "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub' or 'fetchFromGitLab'." extraPostFetch
+            warn "use 'postFetch' instead of 'extraPostFetch' with 'fetchzip' and 'fetchFromGitHub' or 'fetchFromGitLab'." extraPostFetch
           else
             extraPostFetch
         }
