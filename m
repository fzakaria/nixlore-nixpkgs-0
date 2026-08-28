From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.fontbakery: make more tests works
Date: Fri, 28 Aug 2026 09:48:55 +0000
Message-ID: <557334.patch.f90c94d0b962@nixpkgs.nixlore.dev>
In-Reply-To: <557334@nixpkgs.nixlore.dev>
References: <557334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557334/commits/f90c94d0b962e5b9498864a605cc862ce514dc67
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fontbakery/default.nix     | 28 -------------------
 1 file changed, 28 deletions(-)

diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
index 07599868c8ca..da8b5109d471 100644
--- a/pkgs/development/python-modules/fontbakery/default.nix
+++ b/pkgs/development/python-modules/fontbakery/default.nix
@@ -14,7 +14,6 @@
   freetype-py,
   gflanguages,
   gfsubsets,
-  gitMinimal,
   glyphsets,
   installShellFiles,
   jinja2,
@@ -104,7 +103,6 @@ buildPythonPackage (finalAttrs: {
   ++ fonttools.optional-dependencies.ufo;
 
   nativeCheckInputs = [
-    gitMinimal
     pytestCheckHook
     pytest-xdist
     ufolint
@@ -167,38 +165,12 @@ buildPythonPackage (finalAttrs: {
   preCheck = ''
     # Let the tests invoke 'fontbakery' command.
     export PATH="$out/bin:$PATH"
-    # font-v tests assume they are running from a git checkout, although they
-    # don't care which one. Create a dummy git repo to satisfy the tests:
-    git init -b main
-    git config user.email test@example.invalid
-    git config user.name Test
-    git commit --allow-empty --message 'Dummy commit for tests'
   '';
 
   disabledTests = [
     # These require network access
     "test_check_axes_match"
-    "test_check_description_broken_links"
-    "test_check_description_family_update"
-    "test_check_metadata_designer_profiles"
-    "test_check_metadata_has_tags"
-    "test_check_metadata_includes_production_subsets"
-    "test_check_vertical_metrics"
     "test_check_vertical_metrics_regressions"
-    "test_check_cjk_vertical_metrics"
-    "test_check_cjk_vertical_metrics_regressions"
-    "test_check_fontbakery_version_live_apis"
-    "test_command_check_googlefonts"
-    # AssertionError
-    "test_check_shape_languages"
-    "test_command_config_file"
-    "test_config_override"
-  ];
-
-  disabledTestPaths = [
-    # ValueError: Check 'googlefonts/glyphsets/shape_languages' not found
-    "tests/test_checks_filesize.py"
-    "tests/test_checks_googlefonts_overrides.py"
   ];
 
   postInstall = ''
