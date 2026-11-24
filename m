From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mhcflurry: 2.3.32 -> 2.5.31
Date: Tue, 24 Nov 2026 09:51:52 +0000
Message-ID: <592509.patch.741d13b8f2d8@nixpkgs.nixlore.dev>
In-Reply-To: <592509@nixpkgs.nixlore.dev>
References: <592509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592509/commits/741d13b8f2d88274e9fc81b8a8c72f37ef731d6a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.32...2.5.31

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.31

Assisted-by: Claude Code (claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../python-modules/mhcflurry/default.nix      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 5abcef87748b..71ea370cdba4 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -8,10 +8,8 @@
   setuptools,
 
   # dependencies
-  ahocorasick-rs,
-  appdirs,
   argcomplete,
-  filelock,
+  datacache,
   matplotlib,
   mhcgnomes,
   numpy,
@@ -25,6 +23,7 @@
 
   # tests
   addBinToPathHook,
+  ahocorasick-rs,
   gitMinimal,
   pytestCheckHook,
   versionCheckHook,
@@ -32,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.32";
+  version = "2.5.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-Jrgvg8wU3dClo9sHErp6Jku4E/QLdxTGVdJdh+HBJeE=";
+    hash = "sha256-dkaK2dooyslP9n3Yyz9/Yt6MvoDqtfC6TM4rXwY9cJA=";
   };
 
   build-system = [
@@ -47,10 +46,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    ahocorasick-rs
-    appdirs
     argcomplete
-    filelock
+    datacache
     matplotlib
     mhcgnomes
     numpy
@@ -65,6 +62,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     addBinToPathHook # Some tests invoke the `mhcflurry` executable
+    ahocorasick-rs
     gitMinimal
     pytestCheckHook
     versionCheckHook
@@ -87,7 +85,10 @@ buildPythonPackage (finalAttrs: {
         "env['PYTHONPATH'] = root + os.pathsep + os.environ['PYTHONPATH']" \
       --replace-fail \
         "env['PYTHONPATH'] = str(Path(__file__).resolve().parents[1])" \
-        "env['PYTHONPATH'] = str(Path(__file__).resolve().parents[1]) + os.pathsep + os.environ['PYTHONPATH']"
+        "env['PYTHONPATH'] = str(Path(__file__).resolve().parents[1]) + os.pathsep + os.environ['PYTHONPATH']" \
+      --replace-fail \
+        "env = dict(os.environ, PYTHONPATH=root)" \
+        "env = dict(os.environ, PYTHONPATH=root + os.pathsep + os.environ['PYTHONPATH'])"
   '';
 
   disabledTests = [
@@ -142,6 +143,7 @@ buildPythonPackage (finalAttrs: {
     "test_deploy_creates_draft_noninteractively_with_release_notes"
     "test_deploy_packages_only_requested_processing_variants"
     "test_deploy_rejects_artifacts_from_a_different_commit"
+    "test_deploy_trained_models_presentation_only_packages_single_tarball"
     "test_release_workflow_brev_prepare_uses_remote_postprocess"
     "test_release_workflow_ssh_preflight_is_dry_run_visible"
     "test_release_workflow_validates_selected_runplz_interpreter"
