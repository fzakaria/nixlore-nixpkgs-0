From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/xinitd: init
Date: Tue, 15 Sep 2026 05:21:13 +0000
Message-ID: <563440.patch.e0a260e958de@nixpkgs.nixlore.dev>
In-Reply-To: <563440@nixpkgs.nixlore.dev>
References: <563440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563440/commits/e0a260e958de93bec530bbd9127d25556ac2f0c3
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/xinetd.nix             | 65 ++++++++++++++++++++++++++++++
 pkgs/by-name/xi/xinetd/package.nix |  3 ++
 3 files changed, 69 insertions(+)
 create mode 100644 nixos/tests/xinetd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7935904ddb11..2621c1a843df 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2058,6 +2058,7 @@ in
   xautolock = runTest ./xautolock.nix;
   xfce = runTest ./xfce.nix;
   xfce-wayland = runTest ./xfce-wayland.nix;
+  xinetd = runTest ./xinetd.nix;
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
   xpadneo = runTest ./xpadneo.nix;
diff --git a/nixos/tests/xinetd.nix b/nixos/tests/xinetd.nix
new file mode 100644
index 000000000000..65cf49f6b818
--- /dev/null
+++ b/nixos/tests/xinetd.nix
@@ -0,0 +1,65 @@
+{ lib, pkgs, ... }:
+{
+  name = "xinetd";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  containers.machine = {
+    environment.systemPackages = [ pkgs.netcat ];
+
+    services.xinetd = {
+      enable = true;
+      services = [
+        {
+          name = "ping-pong-tcp";
+          protocol = "tcp";
+          port = 8765;
+          unlisted = true;
+          server =
+            let
+              pingPongTcp = pkgs.writeShellScript "ping-pong-tcp" ''
+                read -r line
+                if [ "$line" = "ping" ]; then
+                  echo "pong"
+                fi
+              '';
+            in
+            "${pingPongTcp}";
+        }
+        {
+          name = "ping-pong-udp";
+          protocol = "udp";
+          port = 8766;
+          unlisted = true;
+          server =
+            let
+              pingPongUdp = pkgs.writers.writePython3 "ping-pong-udp" { } ''
+                import socket
+
+                sock = socket.socket(fileno=0)
+                data, peer = sock.recvfrom(1024)
+                sock.connect(peer)
+                if data.strip() == b"ping":
+                    sock.send(b"pong\n")
+              '';
+            in
+            "${pingPongUdp}";
+        }
+      ];
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("xinetd.service")
+    machine.wait_for_open_port(8765)
+
+    with subtest("Query TCP"):
+        output = machine.succeed("nc -w5 localhost 8765 <<<ping")
+        assert "pong" in output, f"Unexpected output: {output}"
+
+    with subtest("Query UDP"):
+        output = machine.succeed("nc -u -w5 localhost 8766 <<<ping")
+        assert "pong" in output, f"Unexpected output: {output}"
+  '';
+}
diff --git a/pkgs/by-name/xi/xinetd/package.nix b/pkgs/by-name/xi/xinetd/package.nix
index 8dfcea649641..66043692e169 100644
--- a/pkgs/by-name/xi/xinetd/package.nix
+++ b/pkgs/by-name/xi/xinetd/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   libtirpc,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     libtirpc
   ];
 
+  passthru.tests.nixos = nixosTests.xinetd;
+
   meta = {
     description = "Secure replacement for inetd";
     platforms = lib.platforms.linux;
