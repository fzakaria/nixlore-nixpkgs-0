From: "Brenek Harrison" <brenekharrison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lrcget: Add upstream links for patches and make dict function more clear
Date: Fri, 18 Sep 2026 02:19:31 +0000
Message-ID: <564408.patch.b6f6f5d7003e@nixpkgs.nixlore.dev>
In-Reply-To: <564408@nixpkgs.nixlore.dev>
References: <564408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564408/commits/b6f6f5d7003e2e5bc0ce5ba0eb9c4f1eb3580fbc
X-GitHub-Login: BrenekH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lr/lrcget/package.nix | 36 ++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lr/lrcget/package.nix b/pkgs/by-name/lr/lrcget/package.nix
index 2d75f9fbe470..1b17b43d6d97 100644
--- a/pkgs/by-name/lr/lrcget/package.nix
+++ b/pkgs/by-name/lr/lrcget/package.nix
@@ -37,11 +37,13 @@ rustPlatform.buildRustPackage rec {
     ./remove-signing-identity.patch
 
     # Make npm ci pass by adding missing packages to package-lock.json
+    # Upstream PR: https://github.com/tranxuanthang/lrcget/pull/408
     ./sync-package-lock.patch
   ];
 
   cargoPatches = [
     # Update charabia crate to v0.10.0 to allow caching of Lindera dictionaries
+    # Upstream PR: https://github.com/tranxuanthang/lrcget/pull/407
     ./update-to-charabia-0.10.0.patch
   ];
 
@@ -86,22 +88,32 @@ rustPlatform.buildRustPackage rec {
       # Here's an example build.rs URL:
       # https://github.com/lindera/lindera/blob/v1.5.1/lindera-cc-cedict/build.rs
 
-      dict = language: filename: hash: {
-        inherit filename language;
-        source = fetchurl {
-          url = "https://lindera.dev/${filename}";
-          inherit hash;
+      dict =
+        {
+          language,
+          filename,
+          hash,
+        }:
+        {
+          inherit filename language;
+          source = fetchurl {
+            url = "https://lindera.dev/${filename}";
+            inherit hash;
+          };
         };
-      };
 
       # LRCGET via charabia requires the Korean and Japanese (unidic) dictionaries.
       dictionaries = {
-        lindera-ko-dic =
-          dict "Korean" "mecab-ko-dic-2.1.1-20180720.tar.gz"
-            "sha256-cCztIcYWfp2a68Z0q17lSvWNREOXXylA030FZ8AgWRo=";
-        lindera-unidic =
-          dict "Japanese" "unidic-mecab-2.1.2.tar.gz"
-            "sha256-JKx1/k5E2XO1XmWEfDX6Suwtt6QaB7ScoSUUbbn8EYk=";
+        lindera-ko-dic = dict {
+          language = "Korean";
+          filename = "mecab-ko-dic-2.1.1-20180720.tar.gz";
+          hash = "sha256-cCztIcYWfp2a68Z0q17lSvWNREOXXylA030FZ8AgWRo=";
+        };
+        lindera-unidic = dict {
+          language = "Japanese";
+          filename = "unidic-mecab-2.1.2.tar.gz";
+          hash = "sha256-JKx1/k5E2XO1XmWEfDX6Suwtt6QaB7ScoSUUbbn8EYk=";
+        };
       };
     in
     ''
