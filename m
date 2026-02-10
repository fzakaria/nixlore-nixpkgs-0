From: "Vinetos" <contact+git@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.python-heatclient: use stestrCheckHook
Date: Tue, 10 Feb 2026 21:50:22 +0000
Message-ID: <489221.patch.3e0e730e1362@nixpkgs.nixlore.dev>
In-Reply-To: <489221@nixpkgs.nixlore.dev>
References: <489221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489221/commits/3e0e730e1362a5f14b736c92166ae3809b95bc52
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vinetos <contact+git@vinetos.fr>
---
 .../python-heatclient/default.nix             | 86 ++++++++++++++-----
 1 file changed, 64 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/python-heatclient/default.nix b/pkgs/development/python-modules/python-heatclient/default.nix
index f15df2138ba0..f0ae95acce82 100644
--- a/pkgs/development/python-modules/python-heatclient/default.nix
+++ b/pkgs/development/python-modules/python-heatclient/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   cliff,
-  fetchPypi,
+  fetchFromGitHub,
   iso8601,
   keystoneauth1,
   openstackdocstheme,
@@ -19,25 +19,30 @@
   requests,
   setuptools,
   sphinxHook,
-  stestr,
+  stestrCheckHook,
   testscenarios,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-heatclient";
   version = "5.0.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_heatclient";
-    inherit version;
-    hash = "sha256-q3CtG+bRPo9gNHl6KJSutDU33EKUun/7C0pBe1ahpx4=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "python-heatclient";
+    tag = finalAttrs.version;
+    hash = "sha256-BpxUUQTBZLR89ks31q5BcBajIP2vcD3Oot1dsXLalX4=";
   };
 
+  env.PBR_VERSION = finalAttrs.version;
+
   build-system = [
     openstackdocstheme
     python-openstackclient
     setuptools
+    pbr
     sphinxHook
   ];
 
@@ -51,7 +56,6 @@ buildPythonPackage rec {
     oslo-i18n
     oslo-serialization
     oslo-utils
-    pbr
     prettytable
     python-swiftclient
     pyyaml
@@ -59,29 +63,67 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    stestr
+    stestrCheckHook
     testscenarios
     requests-mock
   ];
 
-  checkPhase = ''
-    runHook preCheck
-
-    stestr run -e <(echo "
-      heatclient.tests.unit.test_common_http.HttpClientTest.test_get_system_ca_file
-      heatclient.tests.unit.test_deployment_utils.TempURLSignalTest.test_create_temp_url
-    ")
+  # These tests are failing on Python 3.14 because request.pathname2url fails to add // after the protocol's name.
+  # https://github.com/NixOS/nixpkgs/pull/488828#:~:text=discuss%2Epython%2Eorg%2Ft%2Fpathname2url%2Dchanges%2Din%2Dpython%2D3%2D14%2Dbreaking%2Dpip%2Dtests%2F97091
+  disabledTests = [
+    "heatclient.tests.unit.test_shell.ShellTestConfig.test_config_create"
+    "heatclient.tests.unit.test_shell.ShellTestStandaloneToken.test_stack_create_param_file"
+    "heatclient.tests.unit.test_shell.ShellTestStandaloneToken.test_stack_create_only_param_file"
+    "heatclient.tests.unit.test_shell.ShellTestToken.test_stack_create_only_param_file"
+    "heatclient.tests.unit.test_shell.ShellTestToken.test_stack_create_param_file"
+    "heatclient.tests.unit.test_shell.ShellTestUserPass.test_stack_create_param_file"
+    "heatclient.tests.unit.test_shell.ShellTestUserPass.test_stack_create_only_param_file"
+    "heatclient.tests.unit.test_shell.ShellTestUserPassKeystoneV3.test_stack_create_param_file"
+    "heatclient.tests.unit.test_shell.ShellTestUserPassKeystoneV3.test_stack_create_only_param_file"
+    "heatclient.tests.unit.test_template_utils.TestTemplateGetFileFunctions.test_hot_template"
+    "heatclient.tests.unit.test_template_utils.TestTemplateGetFileFunctions.test_hot_template_same_file"
+    "heatclient.tests.unit.test_template_utils.TestTemplateGetFileFunctions.test_hot_template_outputs"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_multiple_environments_empty_registry"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_multiple_environments_default_resources"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_ignore_env_keys"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_multiple_environments_and_files"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_empty_file"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_file"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_relative_file"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_relative_file_up"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_environment_relative_file_tracker"
+    "heatclient.tests.unit.test_template_utils.ShellEnvironmentTest.test_process_multiple_environments_and_files_tracker"
+    "heatclient.tests.unit.test_template_utils.TestTemplateTypeFunctions.test_hot_template"
+    "heatclient.tests.unit.test_template_utils.TestGetTemplateContents.test_get_template_contents_parse_error"
+    "heatclient.tests.unit.test_template_utils.TestGetTemplateContents.test_get_template_contents_file_empty"
+    "heatclient.tests.unit.test_template_utils.TestNestedIncludes.test_env_nested_includes"
+    "heatclient.tests.unit.test_template_utils.TestTemplateInFileFunctions.test_hot_template"
+    "heatclient.tests.unit.test_utils.TestURLFunctions.test_get_template_url"
+    "heatclient.tests.unit.test_utils.TestURLFunctions.test_normalise_file_path_to_url_absolute"
+    "heatclient.tests.unit.test_utils.TestURLFunctions.test_normalise_file_path_to_url_relative"
+  ];
 
-    runHook postCheck
-  '';
+  pythonImportsCheck = [
+    "heatclient"
+    "heatclient.client"
+    "heatclient.common"
+    "heatclient.osc"
+    "heatclient.osc.v1"
+    "heatclient.tests"
+    "heatclient.tests.unit"
+  ];
 
-  pythonImportsCheck = [ "heatclient" ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
 
   meta = {
-    description = "Library for Heat built on the Heat orchestration API";
+    description = "OpenStack Heat Client and bindings";
     mainProgram = "heat";
-    homepage = "https://github.com/openstack/python-heatclient";
+    homepage = "https://docs.openstack.org/python-heatclient/latest/";
+    downloadPage = "https://github.com/openstack/python-heatclient/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
