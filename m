From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] paperless-ngx: make python overrides injectable
Date: Wed, 06 May 2026 23:10:36 +0000
Message-ID: <517473.patch.e97a92dc4a3a@nixpkgs.nixlore.dev>
In-Reply-To: <517473@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473/commits/e97a92dc4a3a2a48aafa9338ba7772b087c8ba76
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 36 +++++++++++++----------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 0a5a27b8d686..aecd4b129ac4 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -27,30 +27,36 @@
   symlinkJoin,
   nltk-data,
   lndir,
+  extraPythonPackageOverrides ? (_final: _prev: { }),
 }:
 let
   pnpm = pnpm_10;
 
-  python = python3.override {
-    self = python;
-    packageOverrides = final: prev: {
-      django = prev.django_5;
-
-      fido2 = prev.fido2.overridePythonAttrs {
-        version = "1.2.0";
+  defaultPythonPackageOverrides = final: prev: {
+    django = prev.django_5;
 
-        src = fetchPypi {
-          pname = "fido2";
-          version = "1.2.0";
-          hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
-        };
+    fido2 = prev.fido2.overridePythonAttrs {
+      version = "1.2.0";
 
-        pytestFlags = [ ];
+      src = fetchPypi {
+        pname = "fido2";
+        version = "1.2.0";
+        hash = "sha256-45+VkgEi1kKD/aXlWB2VogbnBPpChGv6RmL4aqDTMzs=";
       };
 
-      # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
-      ocrmypdf = prev.ocrmypdf_16.override { tesseract = tesseract5; };
+      pytestFlags = [ ];
     };
+
+    # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
+    ocrmypdf = prev.ocrmypdf_16.override { tesseract = tesseract5; };
+  };
+
+  python = python3.override {
+    self = python;
+    packageOverrides = lib.composeManyExtensions [
+      defaultPythonPackageOverrides
+      extraPythonPackageOverrides
+    ];
   };
 
   path = lib.makeBinPath [
