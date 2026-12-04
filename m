From: "Vegard Bieker Matthey" <VegardMatthey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 9.17.0 -> 9.19.0
Date: Fri, 04 Dec 2026 02:14:02 +0000
Message-ID: <597298.patch.a50a9cb9a807@nixpkgs.nixlore.dev>
In-Reply-To: <597298@nixpkgs.nixlore.dev>
References: <597298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597298/commits/a50a9cb9a8071991bf32abfe29e585d51a66e885
X-GitHub-Login: Ar4m1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 pkgs/by-name/ca/calibre/package.nix | 67 +++++++++++++++++++++++++++--
 1 file changed, 64 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 9586d3b82814..e1c084d19edb 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchFromGitHub,
   cmake,
   espeak-ng,
   fetchpatch,
@@ -44,19 +45,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "9.17.0";
+  version = "9.19.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-B1B+qKzl+KD3aME6/beZrWhaY2wc29ixEWLdtBl0O+U=";
+    hash = "sha256-FeTk4w4W/tDCquilndU2y5Bkizd4n1ABG6sdGJd5b/8=";
   };
 
   patches =
     let
-      debian-source = "ds+_1.1.2-1";
+      debian-source = "ds+_1.1.3-1";
       debian-tag = "${finalAttrs.version}+${debian-source}";
     in
     [
@@ -134,6 +135,64 @@ stdenv.mkDerivation (finalAttrs: {
     (python3Packages.python.withPackages (
       ps:
       with ps;
+      let
+        kovidgoyal-langtool = buildPythonPackage rec {
+          pname = "kovidgoyal-langtool";
+          version = "1.3.0";
+          pyproject = true;
+
+          src = fetchFromGitHub {
+            owner = "kovidgoyal";
+            repo = "langtool";
+            tag = "v${version}";
+            hash = "sha256-wtPn0zhXjzNCFkvzztJhyX2Ymhuef+N04aeFrSEM5t0=";
+          };
+
+          build-system = [ setuptools ];
+
+          dependencies = [
+            lxml
+            regex
+          ];
+
+          disabledTests = [
+            "test_jlanguagetool" # uses network
+            "test_diskcache" # uses network
+          ];
+
+          nativeCheckInputs = [
+            pytestCheckHook
+            pytest-xdist
+          ];
+
+          pythonImportsCheck = [ "langtool" ];
+
+          postPatch = ''
+            substituteInPlace setup.py \
+              --replace-fail \
+                "env=dict(os.environ, PYTHONHASHSEED='0'))" \
+                "env=dict(os.environ, PYTHONHASHSEED='0'), check=True)"
+
+            # workaround for rule table test
+            substituteInPlace setup.py \
+              --replace-fail \
+                "jobs = os.environ.get('LANGTOOL_RULE_TABLES_JOBS')" \
+                "cmd += ['--languages', 'en']; jobs = os.environ.get('LANGTOOL_RULE_TABLES_JOBS')"
+          '';
+
+          env = {
+            HOME = "/tmp";
+          };
+
+          meta = {
+            homepage = "https://pypi.org/project/kovidgoyal-langtool";
+            changelog = "https://github.com/kovidgoyal/langtool/releases/tag/v${version}";
+            description = "Grammar and style checking based on LanguageTool rules, ported to Python with a C extension";
+            license = lib.licenses.lgpl21Plus;
+            maintainers = with lib.maintainers; [ ar4m1s ];
+          };
+        };
+      in
       [
         (apsw.overrideAttrs (_oldAttrs: {
           setupPyBuildFlags = [ "--enable=load_extension" ];
@@ -172,6 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
         xxhash
         # the following are distributed with calibre, but we use upstream instead
         odfpy
+        kovidgoyal-langtool
       ]
       ++ lib.optionals (lib.lists.elem stdenv.hostPlatform.system pyqt6-webengine.meta.platforms) [
         # much of calibre's functionality is usable without a web
@@ -263,6 +323,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
+  preCheck = "export CI=true"; # necessary to avoid data race for get_simple_book()
   # `calibre --version` drops a trailing `.0`, so check against a binary reporting the full version
   versionCheckProgram = "${placeholder "out"}/bin/ebook-convert";
   installCheckPhase =
