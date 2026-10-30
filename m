From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] python3Packages.tempest: 46.3.0 -> 47.0.0
Date: Fri, 30 Oct 2026 11:21:38 +0000
Message-ID: <580938.patch.0ba83f3f5795@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/0ba83f3f5795b2d4fdc89a310b8ba01207d6f3ce
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempest/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index b2ecf782f0c7..66ad3d26cb17 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tempest";
-  version = "46.3.0";
+  version = "47.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "tempest";
     tag = finalAttrs.version;
-    hash = "sha256-FwWMIfLjI7ZMb5/B9SXLNNv+XeGr7UTblpCybcRD7dk=";
+    hash = "sha256-ovEVWiJs1tbdHv1y3l9lcHoPKBszpPfDtamz06RFfxY=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
@@ -110,6 +110,8 @@ buildPythonPackage (finalAttrs: {
     "tempest.tests.common.test_concurrency.TestConcurrency.test_run_concurrent_tasks_with_exception"
     "tempest.tests.lib.cli.test_execute.TestExecute.test_execute_with_prefix"
     "tempest.tests.lib.common.test_rest_client.TestRestClientServiceToken.test_log_request_full_omits_service_token"
+    # requires network access
+    "tempest.tests.common.test_image.TestRandomDataServer.test_binds_non_loopback_host"
   ];
 
   pythonImportsCheck = [
