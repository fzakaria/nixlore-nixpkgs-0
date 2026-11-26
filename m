From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocs-rss-plugin: 1.17.9 -> 1.20.0
Date: Thu, 26 Nov 2026 18:53:19 +0000
Message-ID: <593767.patch.fd696848f5fe@nixpkgs.nixlore.dev>
In-Reply-To: <593767@nixpkgs.nixlore.dev>
References: <593767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593767/commits/fd696848f5fed9b5103c842abe83c328a1b64ccb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Guts/mkdocs-rss-plugin/blob/1.20.0/CHANGELOG.md
---
 .../mkdocs-rss-plugin/default.nix              | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
index 2f21bb5c1320..9a6d968ad5e2 100644
--- a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
@@ -7,6 +7,7 @@
   gitpython,
   jsonfeed,
   mkdocs,
+  properdocs,
   pytest-cov-stub,
   pytestCheckHook,
   setuptools,
@@ -16,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-rss-plugin";
-  version = "1.17.9";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Guts";
     repo = "mkdocs-rss-plugin";
     tag = finalAttrs.version;
-    hash = "sha256-rUMjS0+895SsU7qNckLL3BprUQa/3lJDjpwhMkF0jYg=";
+    hash = "sha256-UUXiMWR7lNclV0VHac27bcZwIBxr5oGLluq27TomTgA=";
   };
 
   build-system = [
@@ -34,17 +35,22 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     cachecontrol
     gitpython
-    mkdocs
   ]
   ++ cachecontrol.optional-dependencies.filecache;
 
+  optional-dependencies = {
+    mkdocs = [ mkdocs ];
+    properdocs = [ properdocs ];
+  };
+
   nativeCheckInputs = [
     feedparser
     jsonfeed
     pytest-cov-stub
     pytestCheckHook
     validator-collection
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "mkdocs_rss_plugin" ];
 
@@ -53,9 +59,13 @@ buildPythonPackage (finalAttrs: {
     "test_plugin_config_through_mkdocs"
     "test_remote_image"
     # Configuration error
+    "test_page_processing_without_material"
     "test_plugin_config_blog_enabled"
+    "test_plugin_config_materialx_blog_enabled_but_integration_disabled"
+    "test_plugin_config_materialx_blog_enabled"
     "test_plugin_config_social_cards_enabled_but_integration_disabled"
     "test_plugin_config_theme_material"
+    "test_plugin_config_theme_not_material"
     "test_simple_build"
   ];
 
