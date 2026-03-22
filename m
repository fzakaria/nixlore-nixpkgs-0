From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stirling-pdf: simplify test, add instructions
Date: Sun, 22 Mar 2026 13:53:30 +0000
Message-ID: <502210.patch.6243e4777e75@nixpkgs.nixlore.dev>
In-Reply-To: <502210@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210/commits/6243e4777e756f16a5bc4268b63adab5f32d8237
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../tests/desktop-integration-test.nix        | 63 ++++++++++++++-----
 1 file changed, 47 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix b/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix
index 41fe90e1917a..8b0aa5b5b253 100644
--- a/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix
+++ b/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix
@@ -4,7 +4,7 @@ let
   server = "http://server:${toString port}";
 in
 {
-  name = "stirling-pdf";
+  name = "stirling-pdf-desktop";
   meta = {
     maintainers = with lib.maintainers; [ timhae ];
   };
@@ -24,15 +24,17 @@ in
             SECURITY_ENABLELOGIN = "true";
           };
         };
-        networking.firewall = {
-          allowedTCPPorts = [ port ];
-          allowedUDPPorts = [ port ];
-        };
+        networking.firewall.allowedTCPPorts = [ port ];
       };
     client =
       { config, pkgs, ... }:
       {
+        virtualisation.cores = 4;
         virtualisation.memorySize = 4096;
+        virtualisation.qemu.options = [
+          # Force qemu at 640x480 resolution
+          "-vga none -device virtio-gpu-pci,xres=640,yres=480"
+        ];
         imports = [ (hostPkgs.path + "/nixos/tests/common/wayland-cage.nix") ];
         services.cage.program = lib.getExe pkgs.stirling-pdf-desktop;
         systemd.tmpfiles.settings."stirling-provisioning.json"."/etc/stirling-pdf/stirling-provisioning.json"."L+".argument =
@@ -44,6 +46,8 @@ in
               }
             ''
           );
+        programs.ydotool.enable = true;
+        users.users.alice.extraGroups = [ "ydotool" ];
       };
   };
 
@@ -60,14 +64,14 @@ in
     client.send_chars("stirling\n", 0.1)
 
     # skip telemetry prompt
-    client.sleep(10)
+    client.wait_for_text("analytics")
     client.send_key("shift-tab", 1)
     client.send_key("tab", 1)
     client.send_key("tab", 1)
     client.send_key("kp_enter", 1)
 
     # update password
-    client.sleep(3)
+    client.wait_for_text("password")
     client.send_key("tab", 1)
     client.send_key("shift-tab", 1)
     client.send_key("shift-tab", 1)
@@ -87,15 +91,10 @@ in
     client.send_key("kp_enter", 1)
 
     # version prompt
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("tab", 1)
-    client.send_key("kp_enter", 5)
+    client.wait_for_text("Config")
+    client.execute("ydotool mousemove -a -- 290 220") # Config button
+    client.execute("ydotool click 0xC0")
+    client.wait_for_text("Current Frontend Version")
     client.screenshot("stirling-pdf-version")
     # the screenshots sometimes produce huge ppm files for some reason and it
     # takes forever for the ocr to take place..
@@ -103,4 +102,36 @@ in
     # client.wait_for_text("Current Frontend Version: ${hostPkgs.stirling-pdf-desktop.version}")
     # client.wait_for_text("Current Backend Version: ${hostPkgs.stirling-pdf.version}")
   '';
+
+  # Debug interactively with:
+  # - nix-build -A stirling-pdf.tests.stirling-pdf-desktop.driverInteractive
+  # - ./result/bin/nixos-test-driver
+  # - run_tests()
+  # ssh -o User=root vsock%3 (can also do vsock/3, but % works with scp etc.)
+  interactive.sshBackdoor.enable = true;
+
+  interactive.nodes.client =
+    { pkgs, ... }:
+    {
+      # make the mouse visible
+      services.cage.environment.WLR_NO_HARDWARE_CURSORS = "1";
+    };
+
+  interactive.nodes.server =
+    { ... }:
+    let
+      port = 8080;
+    in
+    {
+      virtualisation.forwardPorts = [
+        {
+          from = "host";
+          host.port = port;
+          guest.port = port;
+        }
+      ];
+
+      # forwarded ports need to be accessible
+      networking.firewall.allowedTCPPorts = [ port ];
+    };
 }
