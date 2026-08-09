From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fava: simplify frontend compilation
Date: Sun, 09 Aug 2026 22:20:07 +0000
Message-ID: <550920.patch.c51160df39c3@nixpkgs.nixlore.dev>
In-Reply-To: <550920@nixpkgs.nixlore.dev>
References: <550920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550920/commits/c51160df39c306c9f33b03ce6fda34c4987c5dab
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of overriding the upstream build with our own, just provide
the required frontend dependencies.
---
 .../python-modules/fava/default.nix           | 59 ++++++++-----------
 .../fava/dont-compile-frontend.patch          | 11 ----
 2 files changed, 24 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fava/dont-compile-frontend.patch

diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
index c150ecc6e368..adf9109cf305 100644
--- a/pkgs/development/python-modules/fava/default.nix
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  buildNpmPackage,
   fetchFromGitHub,
+  fetchNpmDeps,
   stdenv,
   babel,
   beancount,
@@ -14,6 +14,8 @@
   flask-babel,
   jinja2,
   markdown2,
+  nodejs,
+  npmHooks,
   ply,
   pytestCheckHook,
   setuptools-scm,
@@ -21,43 +23,25 @@
   watchfiles,
   werkzeug,
 }:
-let
-  src = buildNpmPackage (finalAttrs: {
-    pname = "fava-frontend";
-    version = "1.30.14";
-
-    src = fetchFromGitHub {
-      owner = "beancount";
-      repo = "fava";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-whfFXZjhZl69cUie/7xFLcsvqUmpDRHVAO56HEsz0HE=";
-    };
-    sourceRoot = "${finalAttrs.src.name}/frontend";
-
-    npmDepsHash = "sha256-FFqBomnTbiJLaxMtEKPkb4/ASFbtcF6lR/MbcK+MiaQ=";
-    makeCacheWritable = true;
-
-    preBuild = ''
-      chmod -R u+w ..
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      cp -R .. $out
-      runHook postInstall
-    '';
-  });
-in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "fava";
-  inherit (src) version;
+  version = "1.30.14";
   pyproject = true;
 
-  inherit src;
+  src = fetchFromGitHub {
+    owner = "beancount";
+    repo = "fava";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-whfFXZjhZl69cUie/7xFLcsvqUmpDRHVAO56HEsz0HE=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
+    src = "${finalAttrs.src}/${finalAttrs.npmRoot}";
+    hash = "sha256-FFqBomnTbiJLaxMtEKPkb4/ASFbtcF6lR/MbcK+MiaQ=";
+  };
 
-  patches = [
-    ./dont-compile-frontend.patch
-  ];
+  npmRoot = "frontend";
 
   postPatch = ''
     substituteInPlace tests/test_cli.py \
@@ -85,6 +69,11 @@ buildPythonPackage {
 
   pythonRelaxDeps = [ "simplejson" ];
 
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "fava" ];
@@ -112,4 +101,4 @@ buildPythonPackage {
       cbrxyz
     ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/fava/dont-compile-frontend.patch b/pkgs/development/python-modules/fava/dont-compile-frontend.patch
deleted file mode 100644
index 11996cbf7bcd..000000000000
--- a/pkgs/development/python-modules/fava/dont-compile-frontend.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/_build_backend.py
-+++ b/_build_backend.py
-@@ -87,7 +87,7 @@
- 
- def _build_fava() -> None:
-     """Run the build steps for Fava."""
--    _compile_frontend()
-+    # _compile_frontend()
-     _compile_translations()
- 
- 
