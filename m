From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tempest: fix urllib3 compatibility
Date: Sun, 04 Jan 2026 00:55:08 +0000
Message-ID: <476751.patch.bcc17b86258a@nixpkgs.nixlore.dev>
In-Reply-To: <476751@nixpkgs.nixlore.dev>
References: <476751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476751/commits/bcc17b86258a46361003b35eb64214090e8c4d78
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempest/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index d73587e58626..b5050fa94bb6 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -20,7 +20,6 @@
   pbr,
   prettytable,
   python,
-  pythonOlder,
   pyyaml,
   setuptools,
   stestr,
@@ -41,6 +40,11 @@ buildPythonPackage rec {
     hash = "sha256-ddm1OE7BDwDM4T9GIB0+qK8WvU/+aC+FBIGWDm3ObHM=";
   };
 
+  postPatch = ''
+    substituteInPlace tempest/lib/common/http.py \
+      --replace-fail 'getheaders()' 'headers'
+  '';
+
   pythonRelaxDeps = [ "defusedxml" ];
 
   build-system = [ setuptools ];
@@ -84,9 +88,6 @@ buildPythonPackage rec {
     chmod +x bin/*
 
     stestr --test-path tempest/tests run -e <(echo "
-      tempest.tests.cmd.test_cleanup.TestTempestCleanup.test_load_json_resource_list
-      tempest.tests.cmd.test_cleanup.TestTempestCleanup.test_load_json_saved_state
-      tempest.tests.cmd.test_cleanup.TestTempestCleanup.test_take_action_got_exception
       tempest.tests.lib.cli.test_execute.TestExecute.test_execute_with_prefix
     ")
   '';
