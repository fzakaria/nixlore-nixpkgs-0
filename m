From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/esphome: Add nixosTest.esphome for device compile check
Date: Thu, 13 Nov 2025 01:13:31 +0000
Message-ID: <461102.patch.9b3127f8a86e@nixpkgs.nixlore.dev>
In-Reply-To: <461102@nixpkgs.nixlore.dev>
References: <461102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461102/commits/9b3127f8a86e850ab4254000e01b4f1087b10e08
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/esphome.nix             | 78 +++++++++++++++++++++++++++++
 pkgs/by-name/es/esphome/package.nix |  5 +-
 3 files changed, 83 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/esphome.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 57af9bd5db9c..4ed601b49b0b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -522,6 +522,7 @@ in
   };
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
+  esphome = runTest ./esphome.nix;
   esphome-dashboard = runTest ./esphome-dashboard.nix;
   etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
   etcd = import ./etcd/default.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/esphome.nix b/nixos/tests/esphome.nix
new file mode 100644
index 000000000000..725b4b1259bf
--- /dev/null
+++ b/nixos/tests/esphome.nix
@@ -0,0 +1,78 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "esphome";
+  meta.maintainers = with lib.maintainers; [
+    thanegill
+    oddlama
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+
+      mkEsphomeConfig =
+        name: attrs:
+        pkgs.writers.writeYAML "${name}.yaml" (
+          {
+            esphome.name = name;
+            wifi.ssid = "test-ssid";
+          }
+          // attrs
+        );
+
+      esp8266 = mkEsphomeConfig "test-esp8266" {
+        esp8266.board = "esp01_1m";
+      };
+
+      esp32Arduino = mkEsphomeConfig "test-esp32-arduino" {
+        esp32 = {
+          variant = "esp32";
+          framework.type = "arduino";
+        };
+      };
+
+      esp32Esp-idf = mkEsphomeConfig "test-esp32-esp-idf" {
+        esp32 = {
+          variant = "esp32";
+          framework.type = "esp-idf";
+        };
+      };
+    in
+    {
+
+      virtualisation = {
+        cores = 4;
+        memorySize = 4096;
+        # Need larger disk for platformio downloads
+        diskSize = 8192;
+      };
+
+      environment.systemPackages = [
+        pkgs.esphome
+      ];
+
+      systemd.tmpfiles.rules = [
+        "C+ /root/${esp8266.name} - - - - ${esp8266}"
+        "C+ /root/${esp32Arduino.name} - - - - ${esp32Arduino}"
+        "C+ /root/${esp32Esp-idf.name} - - - - ${esp32Esp-idf}"
+      ];
+    };
+
+  testScript = ''
+    machine.systemctl("start network-online.target")
+    machine.wait_for_unit("network-online.target")
+
+    machine.succeed("esphome -v config /root/test-esp8266.yaml >&2")
+    machine.succeed("esphome -v compile /root/test-esp8266.yaml >&2")
+
+
+    machine.succeed("rm -rf /root/.esphome /root/.platformio")
+    machine.succeed("esphome -v config /root/test-esp32-arduino.yaml >&2")
+    machine.succeed("esphome -v compile /root/test-esp32-arduino.yaml >&2")
+
+    machine.succeed("rm -rf /root/.esphome /root/.platformio")
+    machine.succeed("esphome -v config /root/test-esp32-esp-idf.yaml >&2")
+    machine.succeed("esphome -v compile /root/test-esp32-esp-idf.yaml >&2")
+  '';
+}
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 9937d72aa04a..2ae6e5929688 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -179,7 +179,10 @@ python.pkgs.buildPythonApplication rec {
   passthru = {
     dashboard = python.pkgs.esphome-dashboard;
     updateScript = callPackage ./update.nix { };
-    tests = { inherit (nixosTests) esphome-dashboard; };
+    tests = {
+      inherit (nixosTests) esphome;
+      inherit (nixosTests) esphome-dashboard;
+    };
   };
 
   meta = {
