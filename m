From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.properdocs: enable tests
Date: Tue, 10 Nov 2026 16:23:53 +0000
Message-ID: <586227.patch.8046781cd84b@nixpkgs.nixlore.dev>
In-Reply-To: <586227@nixpkgs.nixlore.dev>
References: <586227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586227/commits/8046781cd84b0e81ee5ba9162bf59498dced43a6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/properdocs/default.nix     | 90 ++++++-------------
 1 file changed, 26 insertions(+), 64 deletions(-)

diff --git a/pkgs/development/python-modules/properdocs/default.nix b/pkgs/development/python-modules/properdocs/default.nix
index 10db3cc8be97..752a1fd304ea 100644
--- a/pkgs/development/python-modules/properdocs/default.nix
+++ b/pkgs/development/python-modules/properdocs/default.nix
@@ -1,25 +1,33 @@
 {
   lib,
-  babel,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   click,
   colorama,
-  fetchFromGitHub,
   ghp-import,
-  hatchling,
   importlib-metadata,
   jinja2,
   markdown,
   markupsafe,
-  mock,
-  nix-update-script,
   packaging,
   pathspec,
   platformdirs,
-  pyyaml-env-tag,
   pyyaml,
-  pytestCheckHook,
+  pyyaml-env-tag,
   watchdog,
+  babel,
+
+  # tests
+  mock,
+  properdocs-theme-mkdocs,
+  properdocs-theme-readthedocs,
+  pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -56,76 +64,30 @@ buildPythonPackage (finalAttrs: {
     i18n = [ babel ];
   };
 
+  pythonImportsCheck = [
+    "properdocs"
+  ];
+
   nativeCheckInputs = [
     mock
+    properdocs-theme-mkdocs
+    properdocs-theme-readthedocs
     pytestCheckHook
+    versionCheckHook
   ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  pytestFlags = [ "--override-ini=python_files=*tests.py" ];
+  pytestFlags = [
+    "--override-ini=python_files=*tests.py"
+  ];
 
   enabledTestPaths = [ "properdocs" ];
 
   disabledTestPaths = [
     # Issue with pytest
     "properdocs/tests/livereload_tests.py"
-    # Missing dependencies
-    "properdocs/tests/build_tests.py"
-    "properdocs/tests/theme_tests.py"
-    "properdocs/tests/structure/nav_tests.py"
-    "properdocs/tests/structure/page_tests.py"
-  ];
-
-  disabledTests = [
-    # Require mkdocs readthedocs themes
-    "test_build_theme"
-    "test_gh_deploy_theme"
-    "test_serve_theme"
-    "test_load_default_file"
-    "test_load_default_file_prefer_yml"
-    "test_load_default_file_with_yaml"
-    "test_load_from_file"
-    "test_load_from_file_with_relative_paths"
-    "test_load_from_open_file"
-    "test_post_validation_locale"
-    "test_post_validation_locale_invalid_type"
-    "test_post_validation_locale_none"
-    "test_theme_as_complex_config"
-    "test_theme_as_simple_config"
-    "test_theme_as_string"
-    "test_theme_default"
-    "test_uninstalled_theme_as_config"
-    "test_uninstalled_theme_as_string"
-    "test_plugin_config_enabled_for_any_plugin"
-    "test_plugin_config_enabled_for_plugin_with_setting"
-    "test_plugin_config_with"
-    "test_config_option"
-    "test_error_on_pages"
-    "test_missing_theme"
-    "test_deploy"
-    "test_deploy_no_cname"
-    "test_deploy_hostname"
-    "test_deploy_ignore_version_default"
-    "test_deploy_ignore_version"
-    "test_deploy_error"
-    "test_run_build_error_event"
-    "test_create_search_index"
-    "test_event_on_config_defaults"
-    "test_theme"
-    "test_event_on_config"
-    "test_event_on_post"
-    "test_generated_file_constructor"
-    "test_get_files"
-    "test_get_files"
-    "test_search_indexing"
-    "test_script_tag"
-    "test_get_themes"
   ];
 
-  pythonImportsCheck = [ "properdocs" ];
-
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Static site generator";
     homepage = "https://github.com/ProperDocs/properdocs";
