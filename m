From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.scp: add working test
Date: Wed, 03 Jun 2026 07:58:25 +0000
Message-ID: <527468.patch.110f589c7ada@nixpkgs.nixlore.dev>
In-Reply-To: <527468@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468/commits/110f589c7ada9cb8b8c0799d908bfbad16309989
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scp/default.nix            | 12 ++---
 pkgs/development/python-modules/scp/test.nix  | 44 +++++++++++++++++++
 2 files changed, 48 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/scp/test.nix

diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
index 6de1d6d0fbcc..14e386b0571f 100644
--- a/pkgs/development/python-modules/scp/default.nix
+++ b/pkgs/development/python-modules/scp/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   setuptools,
   paramiko,
-  python,
+  testers,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -21,15 +21,11 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ paramiko ];
 
-  checkPhase = ''
-    SCPPY_PORT=10022 ${python.interpreter} test.py
-  '';
-
-  #The Pypi package doesn't include the test
-  doCheck = false;
-
   pythonImportsCheck = [ "scp" ];
 
+  # The test needs a running sshd
+  passthru.tests.test = testers.runNixOSTest ./test.nix;
+
   meta = {
     homepage = "https://github.com/jbardin/scp.py";
     description = "SCP module for paramiko";
diff --git a/pkgs/development/python-modules/scp/test.nix b/pkgs/development/python-modules/scp/test.nix
new file mode 100644
index 000000000000..057d7bb6bf1a
--- /dev/null
+++ b/pkgs/development/python-modules/scp/test.nix
@@ -0,0 +1,44 @@
+{
+  pkgs,
+  ...
+}:
+let
+  scp-test-script = pkgs.python3Packages.buildPythonApplication {
+    inherit (pkgs.python3Packages.scp) src version;
+
+    pname = "scp-test";
+    pyproject = false;
+
+    dependencies = with pkgs.python3Packages; [
+      scp
+    ];
+
+    # Add a shebang to test.py so that patchShebangs can replace it with the correct one
+    postPatch = ''
+      sed -i "1i #!/usr/bin/env python3" test.py
+    '';
+
+    installPhase = ''
+      install -Dm755 "./test.py" "$out/bin/scp-test"
+    '';
+  };
+in
+{
+  name = "Python SCP Library Test";
+
+  nodes.machine = {
+    environment.systemPackages = [ scp-test-script ];
+
+    services.openssh.enable = true;
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+
+    machine.succeed("ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -P \"\"")
+    machine.succeed("cat ~/.ssh/id_ed25519.pub >> ~/.ssh/authorized_keys")
+
+    machine.succeed("${scp-test-script}/bin/scp-test")
+  '';
+}
