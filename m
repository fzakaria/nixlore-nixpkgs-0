From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] paperless-ngx: make python overrides injectable
Date: Thu, 07 May 2026 00:03:44 +0000
Message-ID: <517478.patch.410f8266d3b4@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478/commits/410f8266d3b477937d2ab0f7771fffd3e700b265
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 39 +++++++++++++----------
 1 file changed, 22 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index b1b1a83269a5..71831a1831de 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -27,30 +27,35 @@
   symlinkJoin,
   nltk-data,
   lndir,
+  pythonPackageOverrides ? null,
 }:
 let
   pnpm = pnpm_10;
 
   python = python3.override {
     self = python;
-    packageOverrides = final: prev: {
-      django = prev.django_5;
-
-      fido2 = prev.fido2.overridePythonAttrs {
-        version = "1.2.0";
-
-        src = fetchPypi {
-          pname = "fido2";
-          version = "1.2.0";
-          hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
+    packageOverrides =
+      if pythonPackageOverrides != null then
+        pythonPackageOverrides
+      else
+        final: prev: {
+          django = prev.django_5;
+
+          fido2 = prev.fido2.overridePythonAttrs {
+            version = "1.2.0";
+
+            src = fetchPypi {
+              pname = "fido2";
+              version = "1.2.0";
+              hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
+            };
+
+            pytestFlags = [ ];
+          };
+
+          # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
+          ocrmypdf = prev.ocrmypdf_16.override { tesseract = tesseract5; };
         };
-
-        pytestFlags = [ ];
-      };
-
-      # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
-      ocrmypdf = prev.ocrmypdf_16.override { tesseract = tesseract5; };
-    };
   };
 in
 python.pkgs.buildPythonApplication (
