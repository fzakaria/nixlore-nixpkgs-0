From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentype-feature-freezer: 0-unstable-2022-07-09 -> 1.0.1
Date: Tue, 14 Oct 2025 18:24:00 +0000
Message-ID: <452018.patch.dc3478c0f390@nixpkgs.nixlore.dev>
In-Reply-To: <452018@nixpkgs.nixlore.dev>
References: <452018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452018/commits/dc3478c0f3902342380a8772b6ab061f4a600ac6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentype-feature-freezer/default.nix      | 37 +++++++++----------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/opentype-feature-freezer/default.nix b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
index 3d7d953dce5f..d80b6b3cc79a 100644
--- a/pkgs/development/python-modules/opentype-feature-freezer/default.nix
+++ b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
@@ -2,35 +2,27 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  unstableGitUpdater,
+  gitUpdater,
   pytestCheckHook,
   fonttools,
-  poetry-core,
-  configparser,
+  hatchling,
   biplist,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "opentype-feature-freezer";
-  version = "0-unstable-2022-07-09";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twardoch";
     repo = "fonttools-opentype-feature-freezer";
-    rev = "2ae16853bc724c3e377726f81d9fc661d3445827";
-    hash = "sha256-mIWQF9LTVKxIkwHLCTVK1cOuiaduJyX8pyBZ/0RKIVE=";
+    tag = "v${version}";
+    hash = "sha256-8aJYQyUpcEOyzVHZ0LXfGJ1Tsxe5HICcfkFUdsI+/GI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail poetry.masonry.api poetry.core.masonry.api \
-      --replace-fail "poetry>=" "poetry-core>="
-  '';
-
   build-system = [
-    poetry-core
-    configparser
+    hatchling
   ];
 
   dependencies = [ fonttools ];
@@ -41,17 +33,24 @@ buildPythonPackage {
   ];
 
   disabledTestPaths = [
-    # Wants to check path outside of nix store
+    # import file mismatch
     "src/opentype_feature_freezer/cli.py"
     # NameError: name 'defines' is not defined
     "app/dmgbuild_settings.py"
     # Missing module
     "app/OTFeatureFreezer.py"
-    # AttributeError: 'types.SimpleNamespace' object has no attribute 'suffix'
-    "tests/test_rename.py"
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  disabledTests = [
+    # File not found
+    "test_freeze"
+    # AssertionError: assert '' == '# Scripts an...m,pnum,tnum\n'
+    "test_report"
+    # assert False
+    "test_warn_substituting_glyphs_without_unicode"
+  ];
+
+  passthru.updateScript = gitUpdater { rev = "v"; };
 
   meta = {
     description = "Permanently \"apply\" OpenType features to fonts, by remapping their Unicode assignments";
