From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test-driver: add Testinfra support
Date: Fri, 25 Jul 2025 14:28:29 +0000
Message-ID: <428358.patch.d9ef10d8c146@nixpkgs.nixlore.dev>
In-Reply-To: <428358@nixpkgs.nixlore.dev>
References: <428358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428358/commits/d9ef10d8c14667bb25222967efdb040433291ee9
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extend nixos test Machine to support Testinfra tests
---
 nixos/lib/test-driver/default.nix             |  1 +
 .../src/test_driver/machine/__init__.py       | 27 ++++++++++++++++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nixos-test-driver/testinfra.nix   | 26 ++++++++++++++++++
 4 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/nixos-test-driver/testinfra.nix

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index cb3729941d0e..7a359f9ed212 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication {
       ptpython
       ipython
       remote-pdb
+      pytest-testinfra
     ]
     ++ extraPythonPackages python3Packages;
 
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 8115a5967a2d..093277bf6938 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -25,6 +25,8 @@ from test_driver.logger import AbstractLogger
 from .ocr import perform_ocr_on_screenshot, perform_ocr_variants_on_screenshot
 from .qmp import QMPSession
 
+import testinfra  # type: ignore
+
 CHAR_TO_KEY = {
     "A": "shift-a",
     "N": "shift-n",
@@ -193,6 +195,27 @@ class StartCommand:
         )
 
 
+class TestInfraBackendNix(testinfra.backend.base.BaseBackend):
+    NAME = "Nix"
+
+    def __init__(self, host: testinfra.host.Host, *args: Any, **kwargs: Any):
+        super().__init__(host.name, **kwargs)
+        self._host = host
+
+    def run(
+        self, command: str, *args: str, **kwargs: Any
+    ) -> testinfra.backend.base.CommandResult:
+        cmd = self.get_command(command, *args)
+        rc, output = self._host.execute(cmd)
+        return testinfra.backend.base.CommandResult(
+            backend=self,
+            exit_status=rc,
+            command=cmd,
+            _stdout=output,
+            _stderr="",
+        )
+
+
 class NixStartScript(StartCommand):
     """A start script from nixos/modules/virtualiation/qemu-vm.nix
     that also satisfies the requirement of the BaseStartCommand.
@@ -213,7 +236,7 @@ class NixStartScript(StartCommand):
         return name
 
 
-class Machine:
+class Machine(testinfra.host.Host):
     """A handle to the machine with this name, that also knows how to manage
     the machine lifecycle with the help of a start script / command."""
 
@@ -286,6 +309,8 @@ class Machine:
         self.booted = False
         self.connected = False
 
+        testinfra.host.Host.__init__(self, backend=TestInfraBackendNix(self))
+
     def is_up(self) -> bool:
         return self.booted and self.connected
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 82d53c0613c6..648f7962c070 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -175,6 +175,7 @@ in
           [[ 143 = $(cat $failed/testBuildFailure.exit) ]]
           touch $out
         '';
+    testinfra = runTest ./nixos-test-driver/testinfra.nix;
   };
 
   # NixOS vm tests and non-vm unit tests
diff --git a/nixos/tests/nixos-test-driver/testinfra.nix b/nixos/tests/nixos-test-driver/testinfra.nix
new file mode 100644
index 000000000000..55e89c645773
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/testinfra.nix
@@ -0,0 +1,26 @@
+{
+  name = "Test that testinfra works";
+
+  nodes = {
+    machine = ({ pkgs, ... }: { });
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+
+    assert machine.user('root').exists
+
+    passwd = machine.file("/etc/passwd")
+    assert passwd.exists
+    assert passwd.is_file
+
+    cmd = machine.run("echo hello")
+    assert cmd.rc == 0
+    assert cmd.stdout.strip() == 'hello'
+
+    service = machine.service("multi-user.target")
+    assert service.exists
+    assert service.systemd_properties['Before'] == "shutdown.target", "Before property is not set correctly"
+  '';
+}
