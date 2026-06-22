From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "python3Packages.openstacksdk: 4.10.0 -> 4.13.0"
Date: Mon, 22 Jun 2026 06:52:00 +0000
Message-ID: <534161.patch.fdd9eadc3d5e@nixpkgs.nixlore.dev>
In-Reply-To: <534161@nixpkgs.nixlore.dev>
References: <534161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534161/commits/fdd9eadc3d5e37b3a3e58dd1d8ae14f5c4763b8a
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 00ee4faa2c718d7552775d32d083a30204c931e6.
Not-cherry-picked-because: reverting an erroneous backport
---
 .../python-modules/openstacksdk/default.nix   | 73 +++++++------------
 .../openstacksdk/fix-pyproject.patch          | 19 -----
 .../python-modules/openstacksdk/tests.nix     | 59 +++++++--------
 3 files changed, 57 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/development/python-modules/openstacksdk/fix-pyproject.patch

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
index 3a074800cc7a..0910addc0717 100644
--- a/pkgs/development/python-modules/openstacksdk/default.nix
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -1,69 +1,55 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   callPackage,
-  pbr,
-  setuptools,
-
-  # direct
+  fetchPypi,
+  platformdirs,
   cryptography,
   dogpile-cache,
   jmespath,
   jsonpatch,
   keystoneauth1,
   munch,
+  openstackdocstheme,
   os-service-types,
-  platformdirs,
+  pbr,
   psutil,
   pyyaml,
-
-  # docs
+  requestsexceptions,
+  setuptools,
   sphinxHook,
-  openstackdocstheme,
 }:
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage rec {
   pname = "openstacksdk";
-  version = "4.13.0";
+  version = "4.10.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "openstack";
-    repo = "openstacksdk";
-    tag = finalAttrs.version;
-    hash = "sha256-nMpUNLz7OosoGd5rozWcOcOEf3jdEHo5dhxmOv0xONw=";
-  };
-
-  patches = [
-    ./fix-pyproject.patch
+  outputs = [
+    "out"
+    "man"
   ];
 
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Xd6a4/HiQRqH/1ey142lP6yOrp5brI5YcJJ8ti3fwDM=";
+  };
+
   postPatch = ''
     # Disable rsvgconverter not needed to build manpage
     substituteInPlace doc/source/conf.py \
       --replace-fail "'sphinxcontrib.rsvgconverter'," "#'sphinxcontrib.rsvgconverter',"
   '';
 
-  env.PBR_VERSION = finalAttrs.version;
-
-  build-system = [
-    pbr
-    setuptools
-  ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  sphinxBuilders = [ "man" ];
-
   nativeBuildInputs = [
     openstackdocstheme
     sphinxHook
   ];
 
+  sphinxBuilders = [ "man" ];
+
+  build-system = [ setuptools ];
+
   dependencies = [
     platformdirs
     cryptography
@@ -73,7 +59,9 @@ buildPythonPackage (finalAttrs: {
     keystoneauth1
     munch
     os-service-types
+    pbr
     psutil
+    requestsexceptions
     pyyaml
   ];
 
@@ -84,20 +72,13 @@ buildPythonPackage (finalAttrs: {
     tests = callPackage ./tests.nix { };
   };
 
-  # Non-exhaustive imports
-  pythonImportsCheck = [
-    "openstack"
-    "openstack.config.loader"
-    "openstack.compute.v2.server"
-    "openstack.test"
-  ];
+  pythonImportsCheck = [ "openstack" ];
 
   meta = {
-    description = "SDK for building applications to work with OpenStack clouds.";
-    mainProgram = "openstack";
-    homepage = "https://docs.openstack.org/openstacksdk/latest/";
-    downloadPage = "https://github.com/openstack/openstacksdk/releases/tag/${finalAttrs.src.tag}";
+    description = "SDK for building applications to work with OpenStack";
+    mainProgram = "openstack-inventory";
+    homepage = "https://github.com/openstack/openstacksdk";
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-})
+}
diff --git a/pkgs/development/python-modules/openstacksdk/fix-pyproject.patch b/pkgs/development/python-modules/openstacksdk/fix-pyproject.patch
deleted file mode 100644
index 9ac75f57d179..000000000000
--- a/pkgs/development/python-modules/openstacksdk/fix-pyproject.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 7c1c1ce58..4e9f3a493 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -33,8 +33,12 @@ Repository = "https://opendev.org/openstack/openstacksdk/"
- # TODO(mordred) Move this to an OSC command at some point
- openstack-inventory = "openstack.cloud.cmd.inventory:main"
- 
-+[tool.setuptools.package-data]
-+"*" = ["**/*"]
-+
- [tool.setuptools.packages.find]
--include = ["openstack"]
-+where = ["."]
-+include = ["openstack", "openstack.*"]
- 
- [tool.mypy]
- python_version = "3.11"
-
diff --git a/pkgs/development/python-modules/openstacksdk/tests.nix b/pkgs/development/python-modules/openstacksdk/tests.nix
index b3f093652152..8881cfbc51c8 100644
--- a/pkgs/development/python-modules/openstacksdk/tests.nix
+++ b/pkgs/development/python-modules/openstacksdk/tests.nix
@@ -1,14 +1,15 @@
 {
   buildPythonPackage,
-  stestrCheckHook,
   ddt,
   hacking,
   jsonschema,
+  lib,
   openstacksdk,
   oslo-config,
   oslotest,
   prometheus-client,
   requests-mock,
+  stdenv,
   stestr,
   testscenarios,
 }:
@@ -22,7 +23,6 @@ buildPythonPackage {
   dontInstall = true;
 
   nativeCheckInputs = [
-    stestrCheckHook
     ddt
     hacking
     jsonschema
@@ -35,31 +35,32 @@ buildPythonPackage {
     testscenarios
   ];
 
-  disabledTests = [
-    "openstack.tests.unit.config.test_config.TestConfig.test_force_ipv4_false"
-    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force"
-    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_wait"
-    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force"
-    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_wait"
-    "openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_wait"
-    "openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_error_396"
-    "openstack.tests.unit.test_resource.TestWaitForDelete.test_success_not_found"
-    "openstack.tests.unit.test_resource.TestWaitForDelete.test_status"
-    "openstack.tests.unit.test_resource.TestWaitForDelete.test_callback"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_callback"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_callback_without_progress"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_none"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_with_none"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_different_attribute"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails_different_attribute"
-    "openstack.tests.unit.test_stats.TestStats.test_servers"
-    "openstack.tests.unit.test_stats.TestStats.test_servers_error"
-    "openstack.tests.unit.test_stats.TestStats.test_servers_no_detail"
-    "openstack.tests.unit.test_stats.TestStats.test_projects"
-    "openstack.tests.unit.test_stats.TestStats.test_list_projects"
-    "openstack.tests.unit.test_stats.TestStats.test_timeout"
-  ];
-
+  checkPhase = ''
+    stestr run -e <(echo "
+    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_available_wait
+    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_inspect_failed
+    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_wait
+    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_wait_for_baremetal_node_lock_locked
+    openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force
+    openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_wait
+    openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_error_396
+    openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_wait
+    openstack.tests.unit.test_resource.TestWaitForDelete.test_callback
+    openstack.tests.unit.test_resource.TestWaitForDelete.test_status
+    openstack.tests.unit.test_resource.TestWaitForDelete.test_success_not_found
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_callback
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_callback_without_progress
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails_different_attribute
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_different_attribute
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_none
+    openstack.tests.unit.test_stats.TestStats.test_list_projects
+    openstack.tests.unit.test_stats.TestStats.test_projects
+    openstack.tests.unit.test_stats.TestStats.test_servers
+    openstack.tests.unit.test_stats.TestStats.test_servers_error
+    openstack.tests.unit.test_stats.TestStats.test_servers_no_detail
+    openstack.tests.unit.test_stats.TestStats.test_timeout
+    ")
+  '';
 }
