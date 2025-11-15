From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pymupdf: refactor
Date: Sat, 15 Nov 2025 11:22:19 +0000
Message-ID: <461885.patch.20668929d983@nixpkgs.nixlore.dev>
In-Reply-To: <461885@nixpkgs.nixlore.dev>
References: <461885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461885/commits/20668929d9833b63b47bccc6d994ec7bf968f5ee
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymupdf/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 8b34e256a327..6f3e15e40b1a 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -73,13 +73,16 @@ buildPythonPackage rec {
     unset LD
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     libclang
     swig
-    psutil
     setuptools
   ];
 
+  dependencies = [
+    mupdf-cxx-lib
+  ];
+
   buildInputs = [
     freetype
     harfbuzz
@@ -89,8 +92,6 @@ buildPythonPackage rec {
     gumbo
   ];
 
-  propagatedBuildInputs = [ mupdf-cxx-lib ];
-
   env = {
     # force using system MuPDF (must be defined in environment and empty)
     PYMUPDF_SETUP_MUPDF_BUILD = "";
@@ -110,11 +111,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-  ];
-
-  checkInputs = [
     fonttools
     pillow
+    psutil
     pymupdf-fonts
   ];
 
