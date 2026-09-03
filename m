From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.openstacksdk: 4.13.0 -> 4.20.0
Date: Thu, 03 Sep 2026 03:22:11 +0000
Message-ID: <559362.patch.5bc3ef39eef0@nixpkgs.nixlore.dev>
In-Reply-To: <559362@nixpkgs.nixlore.dev>
References: <559362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559362/commits/5bc3ef39eef08dfb099785929c376f99e9af9c5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/openstacksdk/compare/4.13.0...4.20.0
---
 .../python-modules/openstacksdk/default.nix   |  6 ++--
 .../openstacksdk/fix-pyproject.patch          | 11 ++----
 .../python-modules/openstacksdk/tests.nix     | 34 +++++++------------
 3 files changed, 19 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
index 3a074800cc7a..88c9988a8c56 100644
--- a/pkgs/development/python-modules/openstacksdk/default.nix
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openstacksdk";
-  version = "4.13.0";
+  version = "4.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "openstacksdk";
     tag = finalAttrs.version;
-    hash = "sha256-nMpUNLz7OosoGd5rozWcOcOEf3jdEHo5dhxmOv0xONw=";
+    hash = "sha256-5a4BIbdgAauq8dRBhY+8X2Y90HkGxN3X2VXa6iU0e1E=";
   };
 
   patches = [
@@ -93,7 +93,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "SDK for building applications to work with OpenStack clouds.";
+    description = "SDK for building applications to work with OpenStack clouds";
     mainProgram = "openstack";
     homepage = "https://docs.openstack.org/openstacksdk/latest/";
     downloadPage = "https://github.com/openstack/openstacksdk/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/development/python-modules/openstacksdk/fix-pyproject.patch b/pkgs/development/python-modules/openstacksdk/fix-pyproject.patch
index 9ac75f57d179..468d1cb43ccb 100644
--- a/pkgs/development/python-modules/openstacksdk/fix-pyproject.patch
+++ b/pkgs/development/python-modules/openstacksdk/fix-pyproject.patch
@@ -1,8 +1,8 @@
 diff --git a/pyproject.toml b/pyproject.toml
-index 7c1c1ce58..4e9f3a493 100644
+index bb15ab443..2bc46d2dc 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -33,8 +33,12 @@ Repository = "https://opendev.org/openstack/openstacksdk/"
+@@ -85,6 +85,9 @@ Repository = "https://opendev.org/openstack/openstacksdk/"
  # TODO(mordred) Move this to an OSC command at some point
  openstack-inventory = "openstack.cloud.cmd.inventory:main"
  
@@ -10,10 +10,5 @@ index 7c1c1ce58..4e9f3a493 100644
 +"*" = ["**/*"]
 +
  [tool.setuptools.packages.find]
--include = ["openstack"]
-+where = ["."]
-+include = ["openstack", "openstack.*"]
+ include = ["openstack*"]
  
- [tool.mypy]
- python_version = "3.11"
-
diff --git a/pkgs/development/python-modules/openstacksdk/tests.nix b/pkgs/development/python-modules/openstacksdk/tests.nix
index b3f093652152..994727288be2 100644
--- a/pkgs/development/python-modules/openstacksdk/tests.nix
+++ b/pkgs/development/python-modules/openstacksdk/tests.nix
@@ -1,15 +1,16 @@
 {
   buildPythonPackage,
-  stestrCheckHook,
   ddt,
   hacking,
   jsonschema,
+  keyring,
   openstacksdk,
   oslo-config,
   oslotest,
   prometheus-client,
   requests-mock,
-  stestr,
+  statsd,
+  stestrCheckHook,
   testscenarios,
 }:
 
@@ -22,44 +23,35 @@ buildPythonPackage {
   dontInstall = true;
 
   nativeCheckInputs = [
-    stestrCheckHook
     ddt
     hacking
     jsonschema
+    keyring
     openstacksdk
     oslo-config
     oslotest
     prometheus-client
     requests-mock
-    stestr
+    statsd
+    stestrCheckHook
     testscenarios
   ];
 
   disabledTests = [
-    "openstack.tests.unit.config.test_config.TestConfig.test_force_ipv4_false"
-    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force"
-    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_wait"
     "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force"
-    "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_wait"
-    "openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_wait"
     "openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_error_396"
-    "openstack.tests.unit.test_resource.TestWaitForDelete.test_success_not_found"
-    "openstack.tests.unit.test_resource.TestWaitForDelete.test_status"
+    "openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_wait"
     "openstack.tests.unit.test_resource.TestWaitForDelete.test_callback"
+    "openstack.tests.unit.test_resource.TestWaitForDelete.test_callback_without_progress"
+    "openstack.tests.unit.test_resource.TestWaitForDelete.test_status"
+    "openstack.tests.unit.test_resource.TestWaitForDelete.test_success_not_found"
     "openstack.tests.unit.test_resource.TestWaitForStatus.test_callback"
     "openstack.tests.unit.test_resource.TestWaitForStatus.test_callback_without_progress"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails_different_attribute"
     "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match"
+    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_different_attribute"
     "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_none"
     "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_with_none"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_different_attribute"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails"
-    "openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails_different_attribute"
-    "openstack.tests.unit.test_stats.TestStats.test_servers"
-    "openstack.tests.unit.test_stats.TestStats.test_servers_error"
-    "openstack.tests.unit.test_stats.TestStats.test_servers_no_detail"
-    "openstack.tests.unit.test_stats.TestStats.test_projects"
-    "openstack.tests.unit.test_stats.TestStats.test_list_projects"
-    "openstack.tests.unit.test_stats.TestStats.test_timeout"
   ];
-
 }
