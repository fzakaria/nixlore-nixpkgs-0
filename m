From: "Diogo Correia" <dv_correia@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.docling-parse: use `finalAttrs` pattern
Date: Tue, 02 Jun 2026 14:10:40 +0000
Message-ID: <527148.patch.41b5ab91f1b0@nixpkgs.nixlore.dev>
In-Reply-To: <527148@nixpkgs.nixlore.dev>
References: <527148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527148/commits/41b5ab91f1b0c3f26f1ab11ef165859eb74ca256
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-parse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 8b35cfa4a414..de76ef583e0e 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -23,7 +23,7 @@
   docling-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "docling-parse";
   version = "6.2.0";
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-parse";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-f6PoA+N/Idu9ImpdiZ0STQft7U+UyKNVcRbizDHXag0=";
   };
 
@@ -102,10 +102,10 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/docling-project/docling-parse/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/docling-project/docling-parse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Simple package to extract text with coordinates from programmatic PDFs";
     homepage = "https://github.com/docling-project/docling-parse";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
