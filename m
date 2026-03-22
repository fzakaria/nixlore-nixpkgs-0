From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/stirling-pdf: add desktop integration test
Date: Sun, 22 Mar 2026 13:53:29 +0000
Message-ID: <502210.patch.bd0f9c7dfb4d@nixpkgs.nixlore.dev>
In-Reply-To: <502210@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210/commits/bd0f9c7dfb4d1e73c828a9dbf7c20f16ee006b89
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from pr 499612

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../by-name/st/stirling-pdf/tests/default.nix |   1 +
 .../tests/desktop-integration-test.nix        | 106 ++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix

diff --git a/pkgs/by-name/st/stirling-pdf/tests/default.nix b/pkgs/by-name/st/stirling-pdf/tests/default.nix
index 46f8cc098110..2133afd57b8b 100644
--- a/pkgs/by-name/st/stirling-pdf/tests/default.nix
+++ b/pkgs/by-name/st/stirling-pdf/tests/default.nix
@@ -2,4 +2,5 @@
 {
   basic = pkgs.testers.runNixOSTest ./basic.nix;
   stirling-pdf-modular = pkgs.testers.runNixOSTest ./modular.nix;
+  stirling-pdf-desktop = pkgs.testers.runNixOSTest ./desktop-integration-test.nix;
 }
diff --git a/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix b/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix
new file mode 100644
index 000000000000..41fe90e1917a
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/tests/desktop-integration-test.nix
@@ -0,0 +1,106 @@
+{ lib, hostPkgs, ... }:
+let
+  port = 8080;
+  server = "http://server:${toString port}";
+in
+{
+  name = "stirling-pdf";
+  meta = {
+    maintainers = with lib.maintainers; [ timhae ];
+  };
+
+  enableOCR = true;
+  globalTimeout = 600;
+  nodes = {
+    server =
+      { config, pkgs, ... }:
+      {
+        services.stirling-pdf = {
+          enable = true;
+          package = pkgs.stirling-pdf;
+          environment = {
+            SERVER_PORT = port;
+            DISABLE_ADDITIONAL_FEATURES = "false";
+            SECURITY_ENABLELOGIN = "true";
+          };
+        };
+        networking.firewall = {
+          allowedTCPPorts = [ port ];
+          allowedUDPPorts = [ port ];
+        };
+      };
+    client =
+      { config, pkgs, ... }:
+      {
+        virtualisation.memorySize = 4096;
+        imports = [ (hostPkgs.path + "/nixos/tests/common/wayland-cage.nix") ];
+        services.cage.program = lib.getExe pkgs.stirling-pdf-desktop;
+        systemd.tmpfiles.settings."stirling-provisioning.json"."/etc/stirling-pdf/stirling-provisioning.json"."L+".argument =
+          builtins.toString (
+            pkgs.writeText "stirling-provisioning.json" ''
+              {
+                "serverUrl": "${server}",
+                "lockConnectionMode": true
+              }
+            ''
+          );
+      };
+  };
+
+  testScript = ''
+    server.start()
+    server.wait_for_unit("stirling-pdf.service")
+    server.wait_for_console_text("Stirling-PDF Started")
+
+    # initial login
+    client.start()
+    client.wait_for_text("Sign in to Server")
+    client.send_chars("admin", 0.1)
+    client.send_key("tab", 1)
+    client.send_chars("stirling\n", 0.1)
+
+    # skip telemetry prompt
+    client.sleep(10)
+    client.send_key("shift-tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("kp_enter", 1)
+
+    # update password
+    client.sleep(3)
+    client.send_key("tab", 1)
+    client.send_key("shift-tab", 1)
+    client.send_key("shift-tab", 1)
+    client.send_key("shift-tab", 1)
+    client.send_chars("stirling2", 0.1)
+    client.send_key("tab", 1)
+    client.send_chars("stirling2", 0.1)
+    client.send_key("tab", 1)
+    client.send_key("kp_enter", 1)
+
+    # final login
+    client.wait_for_text("Sign in to Server")
+    client.send_chars("admin", 0.1)
+    client.send_key("tab", 1)
+    client.send_chars("stirling2\n", 0.1)
+    client.wait_for_text("Welcome to Stirling")
+    client.send_key("kp_enter", 1)
+
+    # version prompt
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("tab", 1)
+    client.send_key("kp_enter", 5)
+    client.screenshot("stirling-pdf-version")
+    # the screenshots sometimes produce huge ppm files for some reason and it
+    # takes forever for the ocr to take place..
+    # frontend version is lagging behind for some reason
+    # client.wait_for_text("Current Frontend Version: ${hostPkgs.stirling-pdf-desktop.version}")
+    # client.wait_for_text("Current Backend Version: ${hostPkgs.stirling-pdf.version}")
+  '';
+}
