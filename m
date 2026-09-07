From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ufo2ft: clean-up depenciese
Date: Mon, 07 Sep 2026 18:19:07 +0000
Message-ID: <560978.patch.9e02411347bc@nixpkgs.nixlore.dev>
In-Reply-To: <560978@nixpkgs.nixlore.dev>
References: <560978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560978/commits/9e02411347bc4dde301f6f9496088fdc9ca51e48
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cantarell-fonts/package.nix   |  1 +
 .../python-modules/fontmake/default.nix       |  3 ++-
 .../python-modules/ufo2ft/default.nix         | 21 ++++++++++++-------
 3 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/cantarell-fonts/package.nix b/pkgs/by-name/ca/cantarell-fonts/package.nix
index 53b17c94f1ef..7f76dde8a522 100644
--- a/pkgs/by-name/ca/cantarell-fonts/package.nix
+++ b/pkgs/by-name/ca/cantarell-fonts/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     python3.pkgs.afdko # for otfautohint
     python3.pkgs.cffsubr
     python3.pkgs.ufo2ft
+    python3.pkgs.ufolib2
     python3.pkgs.uharfbuzz
     gettext
   ];
diff --git a/pkgs/development/python-modules/fontmake/default.nix b/pkgs/development/python-modules/fontmake/default.nix
index fa345ddf90ca..ad3cda6872a9 100644
--- a/pkgs/development/python-modules/fontmake/default.nix
+++ b/pkgs/development/python-modules/fontmake/default.nix
@@ -41,7 +41,8 @@ buildPythonPackage rec {
   ]
   ++ fonttools.optional-dependencies.ufo
   ++ fonttools.optional-dependencies.lxml
-  ++ fonttools.optional-dependencies.unicode;
+  ++ fonttools.optional-dependencies.unicode
+  ++ ufo2ft.optional-dependencies.compreffor;
 
   optional-dependencies = {
     pathops = [ skia-pathops ];
diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index 210e1bc514d5..22c330dc396e 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -4,16 +4,17 @@
   buildPythonPackage,
   cffsubr,
   compreffor,
-  cu2qu,
   defcon,
   fetchFromGitHub,
   fontmath,
   fonttools,
   pytestCheckHook,
+  setuptools,
   setuptools-scm,
   skia-pathops,
   syrupy,
   ufolib2,
+  uharfbuzz,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -29,19 +30,15 @@ buildPythonPackage (finalAttrs: {
   };
 
   build-system = [
+    setuptools
     setuptools-scm
   ];
 
   dependencies = [
-    cu2qu
     fontmath
     fonttools
-    defcon
-    compreffor
     booleanoperations
     cffsubr
-    ufolib2
-    skia-pathops
   ]
   ++ fonttools.optional-dependencies.lxml
   ++ fonttools.optional-dependencies.ufo;
@@ -49,7 +46,12 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     syrupy
-  ];
+    ufolib2
+    uharfbuzz
+    defcon
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.compreffor
+  ++ finalAttrs.passthru.optional-dependencies.pathops;
 
   disabledTests = [
     # Do not depend on skia.
@@ -63,6 +65,11 @@ buildPythonPackage (finalAttrs: {
     "test_drop_glyph_names_variable"
     "test_drop_glyph_names_variable"
   ];
+  optional-dependencies = {
+    compreffor = [ compreffor ];
+    cffsubr = [ ];
+    pathops = [ skia-pathops ];
+  };
 
   pythonImportsCheck = [ "ufo2ft" ];
 
