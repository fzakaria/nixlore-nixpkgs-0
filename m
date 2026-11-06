From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.16 -> 2.3.24
Date: Fri, 06 Nov 2026 08:22:52 +0000
Message-ID: <583918.patch.7e1ab0b1838f@nixpkgs.nixlore.dev>
In-Reply-To: <583918@nixpkgs.nixlore.dev>
References: <583918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583918/commits/7e1ab0b1838f07181548eb87b5fd54da7c977b77
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.16...2.3.24

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.24
---
 .../python-modules/mhcflurry/default.nix      | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 28cc968b0eb0..f75fe77d754f 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -10,6 +10,7 @@
   # dependencies
   ahocorasick-rs,
   appdirs,
+  argcomplete,
   matplotlib,
   mhcgnomes,
   numpy,
@@ -29,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.16";
+  version = "2.3.24";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-VPVNynEc4/moNf9WXP2LS7RIIEGfjYynxXgpzJ+R/4s=";
+    hash = "sha256-hnkb3xMbhf1RSKJMuCrQdJvYGTjb+uJsl3xtcsBc/9A=";
   };
 
   build-system = [
@@ -47,6 +48,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     ahocorasick-rs
     appdirs
+    argcomplete
     matplotlib
     mhcgnomes
     numpy
@@ -70,6 +72,21 @@ buildPythonPackage (finalAttrs: {
     MPLBACKEND = "Agg";
   };
 
+  # Test subprocesses override PYTHONPATH, hiding dependencies: extend it instead
+  postPatch = ''
+    substituteInPlace test/test_cli_completion.py \
+      --replace-fail \
+        'env["PYTHONPATH"] = str(REPO_DIR)' \
+        'env["PYTHONPATH"] = str(REPO_DIR) + os.pathsep + os.environ["PYTHONPATH"]'
+    substituteInPlace test/test_cli_startup.py \
+      --replace-fail \
+        "env['PYTHONPATH'] = root" \
+        "env['PYTHONPATH'] = root + os.pathsep + os.environ['PYTHONPATH']" \
+      --replace-fail \
+        "env['PYTHONPATH'] = str(Path(__file__).resolve().parents[1])" \
+        "env['PYTHONPATH'] = str(Path(__file__).resolve().parents[1]) + os.pathsep + os.environ['PYTHONPATH']"
+  '';
+
   disabledTests = [
     # RuntimeError: Missing MHCflurry downloadable file: /homeless-shelter/.local...
     "test_a1_mage_epitope_downloaded_models"
@@ -109,11 +126,6 @@ buildPythonPackage (finalAttrs: {
     "test_training_is_reproducible_from_seed"
     "test_training_retains_noncanonical_allele_names"
 
-    # Subprocess overrides PYTHONPATH, hiding dependencies
-    # ModuleNotFoundError: No module named 'tqdm'
-    "test_catalogue_discovery_with_unknown_environment_release"
-    "test_discovery_does_not_import_numerical_stack"
-
     # FileNotFoundError: [Errno 2] No such file or directory: '/build/pytest-.../fake_mhctools.py'
     # (`#!/usr/bin/env python3` shebang)
     "test_eval_paper_figures_external_predictors_adds_columns"
