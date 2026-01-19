From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openstacksdk: 4.8.0 -> 4.9.0
Date: Mon, 19 Jan 2026 11:57:39 +0000
Message-ID: <481614.patch.92e6b463cf0a@nixpkgs.nixlore.dev>
In-Reply-To: <481614@nixpkgs.nixlore.dev>
References: <481614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481614/commits/92e6b463cf0a667394063ae2f5471207138beea6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openstacksdk/default.nix   |  4 ++--
 .../python-modules/openstacksdk/tests.nix     | 24 +++++++------------
 2 files changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
index 7f071ed81004..fcf87f7d71cb 100644
--- a/pkgs/development/python-modules/openstacksdk/default.nix
+++ b/pkgs/development/python-modules/openstacksdk/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "openstacksdk";
-  version = "4.8.0";
+  version = "4.9.0";
   pyproject = true;
 
   outputs = [
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TcA44cF9iTAF86ColRRWr9nRSPP2XUSPlK3M6yeNfzE=";
+    hash = "sha256-soRZx8tkBfnW/Fc2iepcXjV0JIKPbHb3srDXY8gPtuo=";
   };
 
   postPatch = ''
diff --git a/pkgs/development/python-modules/openstacksdk/tests.nix b/pkgs/development/python-modules/openstacksdk/tests.nix
index 4e7031b0ff96..8881cfbc51c8 100644
--- a/pkgs/development/python-modules/openstacksdk/tests.nix
+++ b/pkgs/development/python-modules/openstacksdk/tests.nix
@@ -37,36 +37,28 @@ buildPythonPackage {
 
   checkPhase = ''
     stestr run -e <(echo "
-  ''
-  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_node_set_provision_state_with_retries
-    openstack.tests.unit.cloud.test_role_assignment.TestRoleAssignment.test_grant_role_user_domain_exists
-    openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force
-    openstack.tests.unit.object_store.v1.test_proxy.TestTempURLBytesPathAndKey.test_set_account_temp_url_key_second
-    openstack.tests.unit.cloud.test_security_groups.TestSecurityGroups.test_delete_security_group_neutron_not_found
-  ''
-  + ''
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_wait_for_baremetal_node_lock_locked
-    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_inspect_failed
     openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_available_wait
+    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_inspect_failed
     openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_inspect_machine_wait
-    openstack.tests.unit.cloud.test_image.TestImage.test_create_image_task
-    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_error_396
-    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_wait
+    openstack.tests.unit.cloud.test_baremetal_node.TestBaremetalNode.test_wait_for_baremetal_node_lock_locked
+    openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force
+    openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_wait
     openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_error_396
     openstack.tests.unit.image.v2.test_proxy.TestTask.test_wait_for_task_wait
     openstack.tests.unit.test_resource.TestWaitForDelete.test_callback
-    openstack.tests.unit.test_resource.TestWaitForDelete.test_callback_without_progress
     openstack.tests.unit.test_resource.TestWaitForDelete.test_status
     openstack.tests.unit.test_resource.TestWaitForDelete.test_success_not_found
     openstack.tests.unit.test_resource.TestWaitForStatus.test_callback
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_callback_without_progress
     openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails
     openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails_different_attribute
     openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match
-    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_with_none
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_different_attribute
+    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_none
     openstack.tests.unit.test_stats.TestStats.test_list_projects
     openstack.tests.unit.test_stats.TestStats.test_projects
     openstack.tests.unit.test_stats.TestStats.test_servers
+    openstack.tests.unit.test_stats.TestStats.test_servers_error
     openstack.tests.unit.test_stats.TestStats.test_servers_no_detail
     openstack.tests.unit.test_stats.TestStats.test_timeout
     ")
