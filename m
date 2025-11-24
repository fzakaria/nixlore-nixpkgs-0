From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/clamav: add test for using tcp sockets
Date: Mon, 24 Nov 2025 15:52:06 +0000
Message-ID: <464614.patch.aa8136d04c1e@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614/commits/aa8136d04c1e6f5decdb8ffe895e7c259fe2981c
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clamav/default.nix   |  1 +
 nixos/tests/clamav/tcpsocket.nix | 45 ++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/tests/clamav/tcpsocket.nix

diff --git a/nixos/tests/clamav/default.nix b/nixos/tests/clamav/default.nix
index 5773402c17ff..f264f61bc992 100644
--- a/nixos/tests/clamav/default.nix
+++ b/nixos/tests/clamav/default.nix
@@ -2,4 +2,5 @@
 
 {
   clamonacc = runTest ./clamonacc.nix;
+  tcpsocket = runTest ./tcpsocket.nix;
 }
diff --git a/nixos/tests/clamav/tcpsocket.nix b/nixos/tests/clamav/tcpsocket.nix
new file mode 100644
index 000000000000..26b18c1b8ccb
--- /dev/null
+++ b/nixos/tests/clamav/tcpsocket.nix
@@ -0,0 +1,45 @@
+# Test ClamAV with TCP sockets enabled.
+
+{ lib, pkgs, ... }:
+{
+  name = "clamav";
+  nodes = {
+    machine = {
+      imports = [ ./definition.nix ];
+
+      services.clamav.daemon = {
+        enable = true;
+        settings = {
+          LogTime = true;
+          LogClean = true;
+          LogVerbose = true;
+          ExtendedDetectionInfo = true;
+          ExitOnOOM = true;
+          TCPSocket = 3310;
+          TCPAddr = [ "127.0.0.1" ];
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("default.target")
+
+    machine.succeed("echo CLAMAVTEST > /opt/testfile")
+    machine.succeed("echo OK > /opt/ok")
+
+    # Check connection over TCP works
+    machine.succeed("sed '/LocalSocket/d' /etc/clamav/clamd.conf > tcp.conf")
+    machine.succeed("clamdscan -c tcp.conf /opt/ok")
+    machine.fail("clamdscan -c tcp.conf /opt/testfile")
+
+    # Check connection over Unix socket works
+    machine.succeed("sed '/TCP/d' /etc/clamav/clamd.conf > unix.conf")
+    machine.succeed("clamdscan -c unix.conf /opt/ok")
+    machine.succeed("clamdscan -c unix.conf --fdpass /opt/ok")
+    machine.fail("clamdscan -c unix.conf /opt/testfile")
+    machine.fail("clamdscan -c unix.conf --fdpass /opt/testfile")
+  '';
+}
