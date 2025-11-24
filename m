From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/clamav: add option to disable socket activation
Date: Mon, 24 Nov 2025 15:52:08 +0000
Message-ID: <464614.patch.491833693d30@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614/commits/491833693d308b2321f2d45b0a45ec04e8225637
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add a test to test multiple TCP addr + no socket activation
---
 nixos/modules/services/security/clamav.nix | 29 ++++++++++--
 nixos/tests/clamav/default.nix             |  1 +
 nixos/tests/clamav/multiple-tcp-addr.nix   | 54 ++++++++++++++++++++++
 3 files changed, 79 insertions(+), 5 deletions(-)
 create mode 100644 nixos/tests/clamav/multiple-tcp-addr.nix

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index f40b24df9c60..c029b08dff1b 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -23,6 +23,10 @@ let
 
   tcpEnabled = cfg.daemon.settings ? TCPSocket;
   tcpAddrs = lib.toList (cfg.daemon.settings.TCPAddr or (if tcpEnabled then [ "any" ] else [ ]));
+
+  # Daemon unit to wait on for dependent services.
+  daemonUnit =
+    if cfg.daemon.socketActivation then "clamav-daemon.socket" else "clamav-daemon.service";
 in
 {
   imports = [
@@ -67,6 +71,17 @@ in
             for details on supported values.
           '';
         };
+
+        socketActivation = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = ''
+            Use systemd socket activation for the ClamAV daemon.
+
+            This is the recommended approach with ClamAV daemon, however it does not support listening on multiple TCP addresses.
+            If you turn this option off, there is no guarantee that ClamAV daemon will be up and running when the service is started.
+          '';
+        };
       };
 
       clamonacc = {
@@ -213,8 +228,12 @@ in
         message = "ClamAV on-access scanner requires ClamAV daemon to operate";
       }
       {
-        assertion = builtins.length tcpAddrs < 2;
-        message = "ClamAV only supports at most one TCPAddr with socket activation";
+        assertion = cfg.daemon.socketActivation -> (builtins.length tcpAddrs < 2);
+        message = ''
+          ClamAV only supports at most one TCPAddr with socket activation.
+
+          Set `services.clamav.daemon.socketActivation = false;` to use multiple TCPAddr.
+        '';
       }
     ];
 
@@ -295,7 +314,7 @@ in
       documentation = [ "man:clamd(8)" ];
       after = lib.optionals cfg.updater.enable [ "clamav-freshclam.service" ];
       wants = lib.optionals cfg.updater.enable [ "clamav-freshclam.service" ];
-      requires = [ "clamav-daemon.socket" ];
+      requires = lib.optionals cfg.daemon.socketActivation [ "clamav-daemon.socket" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ clamdConfigFile ];
 
@@ -315,8 +334,8 @@ in
 
     systemd.services.clamav-clamonacc = lib.mkIf cfg.clamonacc.enable {
       description = "ClamAV on-access scanner (clamonacc)";
-      after = [ "clamav-daemon.socket" ];
-      requires = [ "clamav-daemon.socket" ];
+      after = [ daemonUnit ];
+      requires = [ daemonUnit ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ clamdConfigFile ];
 
diff --git a/nixos/tests/clamav/default.nix b/nixos/tests/clamav/default.nix
index f264f61bc992..533f903591ac 100644
--- a/nixos/tests/clamav/default.nix
+++ b/nixos/tests/clamav/default.nix
@@ -3,4 +3,5 @@
 {
   clamonacc = runTest ./clamonacc.nix;
   tcpsocket = runTest ./tcpsocket.nix;
+  multiple-tcp-addr = runTest ./multiple-tcp-addr.nix;
 }
diff --git a/nixos/tests/clamav/multiple-tcp-addr.nix b/nixos/tests/clamav/multiple-tcp-addr.nix
new file mode 100644
index 000000000000..983ab37d2079
--- /dev/null
+++ b/nixos/tests/clamav/multiple-tcp-addr.nix
@@ -0,0 +1,54 @@
+# Test ClamAV with multiple TCPAddr options enabled.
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
+        socketActivation = false;
+        settings = {
+          LogTime = true;
+          LogClean = true;
+          LogVerbose = true;
+          ExtendedDetectionInfo = true;
+          ExitOnOOM = true;
+          TCPSocket = 3310;
+          TCPAddr = [
+            "127.0.0.1"
+            "::1"
+          ];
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
+    # Check connection over first TCP socket works
+    machine.succeed("sed '/LocalSocket|127.0.0.1/d' /etc/clamav/clamd.conf > tcp1.conf")
+    machine.succeed("clamdscan -c tcp1.conf /opt/ok")
+    machine.fail("clamdscan -c tcp1.conf /opt/testfile")
+
+    # Check connection over first TCP socket works
+    machine.succeed("sed '/LocalSocket|::1/d' /etc/clamav/clamd.conf > tcp2.conf")
+    machine.succeed("clamdscan -c tcp2.conf /opt/ok")
+    machine.fail("clamdscan -c tcp2.conf /opt/testfile")
+
+    # Check connection over Unix socket works
+    machine.succeed("sed '/TCP/d' /etc/clamav/clamd.conf > unix.conf")
+    machine.succeed("clamdscan -c unix.conf /opt/ok")
+    machine.succeed("clamdscan -c unix.conf --fdpass /opt/ok")
+    machine.fail("clamdscan -c unix.conf /opt/testfile")
+    machine.fail("clamdscan -c unix.conf --fdpass /opt/testfile")
+  '';
+}
