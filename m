From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docling-serve: drop withCPU toggle
Date: Mon, 31 Aug 2026 13:33:27 +0000
Message-ID: <558394.patch.af54a67e5105@nixpkgs.nixlore.dev>
In-Reply-To: <558394@nixpkgs.nixlore.dev>
References: <558394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558394/commits/af54a67e510507e6638f0c4b452a203cf48a8b30
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docling-serve/package.nix                 | 2 --
 pkgs/development/python-modules/docling-serve/default.nix | 4 +---
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/docling-serve/package.nix b/pkgs/by-name/do/docling-serve/package.nix
index 38fee14abdcc..daf5cd62651d 100644
--- a/pkgs/by-name/do/docling-serve/package.nix
+++ b/pkgs/by-name/do/docling-serve/package.nix
@@ -4,7 +4,6 @@
   withUI ? false,
   withTesserocr ? false,
   withRapidocr ? false,
-  withCPU ? false,
 }:
 
 (python3Packages.toPythonApplication (
@@ -13,7 +12,6 @@
       withUI
       withTesserocr
       withRapidocr
-      withCPU
       ;
   }
 ))
diff --git a/pkgs/development/python-modules/docling-serve/default.nix b/pkgs/development/python-modules/docling-serve/default.nix
index 0048ace5cd1e..c9182ecaa97b 100644
--- a/pkgs/development/python-modules/docling-serve/default.nix
+++ b/pkgs/development/python-modules/docling-serve/default.nix
@@ -46,7 +46,6 @@
   withUI ? false,
   withTesserocr ? false,
   withRapidocr ? false,
-  withCPU ? false,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -104,8 +103,7 @@ buildPythonPackage (finalAttrs: {
   ++ uvicorn.optional-dependencies.standard
   ++ lib.optionals withUI finalAttrs.passthru.optional-dependencies.ui
   ++ lib.optionals withTesserocr finalAttrs.passthru.optional-dependencies.tesserocr
-  ++ lib.optionals withRapidocr finalAttrs.passthru.optional-dependencies.rapidocr
-  ++ lib.optionals withCPU finalAttrs.passthru.optional-dependencies.cpu;
+  ++ lib.optionals withRapidocr finalAttrs.passthru.optional-dependencies.rapidocr;
 
   optional-dependencies = {
     ui = [
