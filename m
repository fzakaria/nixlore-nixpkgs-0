From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python314Packages.python-cinderclient: clean up failing tests
Date: Wed, 05 Aug 2026 14:08:16 +0000
Message-ID: <549548.patch.de0169ba313a@nixpkgs.nixlore.dev>
In-Reply-To: <549548@nixpkgs.nixlore.dev>
References: <549548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549548/commits/de0169ba313af7100de43d6fea2fce58486e96c7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-cinderclient/default.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/python-cinderclient/default.nix b/pkgs/development/python-modules/python-cinderclient/default.nix
index 7f7ea4edc134..6b3c99c167a8 100644
--- a/pkgs/development/python-modules/python-cinderclient/default.nix
+++ b/pkgs/development/python-modules/python-cinderclient/default.nix
@@ -62,19 +62,7 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
 
-    #   File "/build/python-cinderclient-9.6.0/cinderclient/client.py", line 196, in request
-    # if raise_exc and resp.status_code >= 400:
-    #                  ^^^^^^^^^^^^^^^^^^^^^^^
-    #
-    # TypeError: '>=' not supported between instances of 'Mock' and 'int'
-    stestr run -e <(echo "
-      cinderclient.tests.unit.test_client.ClientTest.test_keystone_request_raises_auth_failure_exception
-      cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method
-      cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method_raises_badrequest
-      cinderclient.tests.unit.test_client.ClientTest.test_sessionclient_request_method_raises_overlimit
-      cinderclient.tests.unit.test_shell.ShellTest.test_password_prompted
-      cinderclient.tests.unit.test_shell.TestLoadVersionedActions.test_load_versioned_actions_with_help
-    ")
+    stestr run
 
     runHook postCheck
   '';
