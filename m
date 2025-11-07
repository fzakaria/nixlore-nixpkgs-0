From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.pytest-lsp: 0.4.3 -> 1.0.0
Date: Fri, 07 Nov 2025 02:35:54 +0000
Message-ID: <459340.patch.a9352160f133@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340/commits/a9352160f133ce9b7410da232fc82308d3d71c5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/swyddfa/lsp-devtools/blob/develop/lib/pytest-lsp/CHANGES.md
---
 pkgs/development/python-modules/pytest-lsp/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-lsp/default.nix b/pkgs/development/python-modules/pytest-lsp/default.nix
index 4fa32e477d79..d1758b118cf6 100644
--- a/pkgs/development/python-modules/pytest-lsp/default.nix
+++ b/pkgs/development/python-modules/pytest-lsp/default.nix
@@ -3,20 +3,21 @@
   fetchPypi,
   buildPythonPackage,
   hatchling,
-  pygls,
+  pygls_2,
   pytestCheckHook,
   pytest-asyncio,
+  packaging,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-lsp";
-  version = "0.4.3";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "pytest_lsp";
-    hash = "sha256-ND9r2i+qMg7V/Ld8lCDScDzlZdHRRP6CfjGYp9wpkRw=";
+    hash = "sha256-uoyVstl1o2Akn/pXaOHm9E2H0Q73dUBw07MhECckovE=";
   };
 
   build-system = [
@@ -24,8 +25,9 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    pygls
+    pygls_2
     pytest-asyncio
+    packaging
   ];
 
   nativeCheckInputs = [
