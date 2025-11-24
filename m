From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/clamav: move test to a new directory
Date: Mon, 24 Nov 2025 15:52:04 +0000
Message-ID: <464614.patch.4224319cbccc@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614/commits/4224319cbcccac206deb0af5489925d2208ff7ac
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  2 +-
 nixos/tests/clamav.nix           | 45 --------------------------------
 nixos/tests/clamav/clamonacc.nix | 45 ++++++++++++++++++++++++++++++++
 nixos/tests/clamav/default.nix   |  5 ++++
 4 files changed, 51 insertions(+), 46 deletions(-)
 delete mode 100644 nixos/tests/clamav.nix
 create mode 100644 nixos/tests/clamav/clamonacc.nix
 create mode 100644 nixos/tests/clamav/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c26c0d48644c..dd71f3645828 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -358,7 +358,7 @@ in
   cinnamon = runTest ./cinnamon.nix;
   cinnamon-wayland = runTest ./cinnamon-wayland.nix;
   cjdns = runTest ./cjdns.nix;
-  clamav = runTest ./clamav.nix;
+  clamav = import ./clamav { inherit runTest; };
   clatd = runTest ./clatd.nix;
   clickhouse = import ./clickhouse {
     inherit runTest;
diff --git a/nixos/tests/clamav.nix b/nixos/tests/clamav.nix
deleted file mode 100644
index b84a195747e7..000000000000
--- a/nixos/tests/clamav.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-# Test ClamAV.
-
-{ lib, pkgs, ... }:
-{
-  name = "clamav";
-  nodes = {
-    machine = {
-      services.clamav = {
-        daemon.enable = true;
-        clamonacc.enable = true;
-
-        daemon.settings = {
-          OnAccessPrevention = true;
-          OnAccessIncludePath = "/opt";
-        };
-      };
-
-      # Add the definition for our test file.
-      # We cannot download definitions from Internet using freshclam in sandboxed test.
-      systemd.tmpfiles.settings."10-eicar"."/var/lib/clamav/test.hdb".L.argument = "${pkgs.runCommand
-        "test.hdb"
-        { }
-        ''
-          echo CLAMAVTEST > testfile
-          ${lib.getExe' pkgs.clamav "sigtool"} --sha256 testfile > $out
-        ''
-      }";
-
-      # Test using /opt as the ClamAV on-access scanner-protected directory.
-      systemd.tmpfiles.settings."10-testdir"."/opt".d = { };
-    };
-  };
-
-  testScript = ''
-    start_all()
-
-    machine.wait_for_unit("default.target")
-
-    # Write test file into the test directory.
-    # This won't trigger ClamAV as it scans on file open.
-    machine.succeed("echo CLAMAVTEST > /opt/testfile")
-
-    machine.fail("cat /opt/testfile")
-  '';
-}
diff --git a/nixos/tests/clamav/clamonacc.nix b/nixos/tests/clamav/clamonacc.nix
new file mode 100644
index 000000000000..b84a195747e7
--- /dev/null
+++ b/nixos/tests/clamav/clamonacc.nix
@@ -0,0 +1,45 @@
+# Test ClamAV.
+
+{ lib, pkgs, ... }:
+{
+  name = "clamav";
+  nodes = {
+    machine = {
+      services.clamav = {
+        daemon.enable = true;
+        clamonacc.enable = true;
+
+        daemon.settings = {
+          OnAccessPrevention = true;
+          OnAccessIncludePath = "/opt";
+        };
+      };
+
+      # Add the definition for our test file.
+      # We cannot download definitions from Internet using freshclam in sandboxed test.
+      systemd.tmpfiles.settings."10-eicar"."/var/lib/clamav/test.hdb".L.argument = "${pkgs.runCommand
+        "test.hdb"
+        { }
+        ''
+          echo CLAMAVTEST > testfile
+          ${lib.getExe' pkgs.clamav "sigtool"} --sha256 testfile > $out
+        ''
+      }";
+
+      # Test using /opt as the ClamAV on-access scanner-protected directory.
+      systemd.tmpfiles.settings."10-testdir"."/opt".d = { };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("default.target")
+
+    # Write test file into the test directory.
+    # This won't trigger ClamAV as it scans on file open.
+    machine.succeed("echo CLAMAVTEST > /opt/testfile")
+
+    machine.fail("cat /opt/testfile")
+  '';
+}
diff --git a/nixos/tests/clamav/default.nix b/nixos/tests/clamav/default.nix
new file mode 100644
index 000000000000..5773402c17ff
--- /dev/null
+++ b/nixos/tests/clamav/default.nix
@@ -0,0 +1,5 @@
+{ runTest }:
+
+{
+  clamonacc = runTest ./clamonacc.nix;
+}
