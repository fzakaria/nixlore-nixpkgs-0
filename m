From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click: build offline documentation
Date: Sun, 15 Nov 2026 00:10:19 +0000
Message-ID: <588407.patch.d49516ec0a94@nixpkgs.nixlore.dev>
In-Reply-To: <588407@nixpkgs.nixlore.dev>
References: <588407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588407/commits/d49516ec0a945e16e04cc5217ff2fa6128c54423
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click/default.nix          | 33 ++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index 60fdfb7f848a..311db5cca6db 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -1,8 +1,14 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  sphinxHook,
+  pallets-sphinx-themes,
+  sphinxcontrib-log-cabinet,
+  sphinx-tabs,
+  myst-parser,
 
   # large-rebuild downstream dependencies and applications
   flask,
@@ -13,7 +19,7 @@
   flit-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "click";
   version = "8.5.1";
   pyproject = true;
@@ -21,7 +27,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "click";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-dG59ZMxp+jV0CT10mZaX4p8lWR7WmIn5WyrBkEnIj4I=";
   };
 
@@ -41,6 +47,25 @@ buildPythonPackage rec {
     "test_file_surrogates"
   ];
 
+  # Separate derivation; `myst-parser` indirectly depends on `click`
+  passthru.doc = stdenv.mkDerivation {
+    inherit (finalAttrs) src meta;
+    name = "${finalAttrs.finalPackage.name}-doc";
+
+    nativeBuildInputs = [
+      sphinxHook
+      pallets-sphinx-themes
+      sphinxcontrib-log-cabinet
+      sphinx-tabs
+      myst-parser
+      finalAttrs.finalPackage
+    ];
+
+    postInstallSphinx = ''
+      mv $out/share/doc/${finalAttrs.finalPackage.name}-doc $out/share/doc/${finalAttrs.finalPackage.name}
+    '';
+  };
+
   passthru.tests = {
     inherit
       black
@@ -52,7 +77,7 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/pallets/click/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/pallets/click/blob/${finalAttrs.version}/CHANGES.rst";
     homepage = "https://click.palletsprojects.com/";
     description = "Create beautiful command line interfaces in Python";
     longDescription = ''
@@ -62,4 +87,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nickcao ];
   };
-}
+})
