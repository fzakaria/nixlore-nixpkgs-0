From: "aHilsberg" <78252946+aHilsberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testers.runNixOSTest: QMPAPIError constructor refering to wrong fields of qmp error message
Date: Wed, 23 Sep 2026 16:59:53 +0000
Message-ID: <566264.patch.1fd39e0c4e0b@nixpkgs.nixlore.dev>
In-Reply-To: <566264@nixpkgs.nixlore.dev>
References: <566264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566264/commits/1fd39e0c4e0b0a90339715b7e41d7681bb23a99b
X-GitHub-Login: aHilsberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #566262
---
 .../src/test_driver/machine/qmp.py            |  5 +++--
 nixos/tests/all-tests.nix                     |  1 +
 .../tests/nixos-test-driver/qmp-api-error.nix | 22 +++++++++++++++++++
 3 files changed, 26 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/nixos-test-driver/qmp-api-error.nix

diff --git a/nixos/lib/test-driver/src/test_driver/machine/qmp.py b/nixos/lib/test-driver/src/test_driver/machine/qmp.py
index f8d2b4e887d8..6a5612e8a0c4 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/qmp.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/qmp.py
@@ -14,9 +14,10 @@ logger = logging.getLogger(__name__)
 class QMPAPIError(RuntimeError):
     def __init__(self, message: dict[str, Any]):
         assert "error" in message, "Not an error message!"
+        error = message["error"]
         try:
-            self.class_name = message["class"]
-            self.description = message["desc"]
+            self.class_name = error["class"]
+            self.description = error["desc"]
             # NOTE: Some errors can occur before the Server is able to read the
             # id member; in these cases the id member will not be part of the
             # error response, even if provided by the client.
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..1e61fc4e4e4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -193,6 +193,7 @@ in
     extra-python-packages = runTest ./nixos-test-driver/extra-python-packages.nix;
     lib-extend = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./nixos-test-driver/lib-extend.nix { };
     node-name = runTest ./nixos-test-driver/node-name.nix;
+    qmp-api-error = runTest ./nixos-test-driver/qmp-api-error.nix;
     busybox = runTest ./nixos-test-driver/busybox.nix;
     ssh-backdoor = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/ssh-backdoor.nix;
     console-log = runTest ./nixos-test-driver/console-log.nix;
diff --git a/nixos/tests/nixos-test-driver/qmp-api-error.nix b/nixos/tests/nixos-test-driver/qmp-api-error.nix
new file mode 100644
index 000000000000..30a322721943
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/qmp-api-error.nix
@@ -0,0 +1,22 @@
+{
+  name = "qmp-api-error";
+
+  nodes.machine = { };
+
+  testScript = ''
+    from test_driver.machine.qmp import QMPAPIError
+
+    machine.start()
+
+    assert machine.qmp_client is not None
+
+    try:
+        machine.qmp_client.send("this-command-does-not-exist")
+    except QMPAPIError as error:
+        t.assertEqual(error.class_name, "CommandNotFound")
+        t.assertTrue(error.description)
+        t.assertIsNone(error.transaction_id)
+    else:
+        raise AssertionError("expected QMPAPIError")
+  '';
+}
