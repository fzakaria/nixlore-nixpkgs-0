From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nemorosa: init tests
Date: Tue, 18 Nov 2025 19:09:26 +0000
Message-ID: <462968.patch.39f22b8468ac@nixpkgs.nixlore.dev>
In-Reply-To: <462968@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968/commits/39f22b8468ac1346debde74d09e7724cce8279de
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/nemorosa.nix             | 68 ++++++++++++++++++++++++++++
 pkgs/by-name/ne/nemorosa/package.nix |  5 ++
 3 files changed, 74 insertions(+)
 create mode 100644 nixos/tests/nemorosa.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 59e67971f083..b08c9f449322 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1037,6 +1037,7 @@ in
   nebula-lighthouse-service = runTest ./nebula-lighthouse-service.nix;
   nebula.connectivity = runTest ./nebula/connectivity.nix;
   nebula.reload = runTest ./nebula/reload.nix;
+  nemorosa = runTest ./nemorosa.nix;
   neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
   netbox-upgrade = runTest ./web-apps/netbox-upgrade.nix;
diff --git a/nixos/tests/nemorosa.nix b/nixos/tests/nemorosa.nix
new file mode 100644
index 000000000000..a73ed0ca291d
--- /dev/null
+++ b/nixos/tests/nemorosa.nix
@@ -0,0 +1,68 @@
+{ lib, pkgs, ... }:
+{
+  name = "nemorosa";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      undefined-landmark
+    ];
+  };
+
+  nodes.machine =
+    let
+      qbitUrl = "qbittorrent+http://user:adminadmin@localhost:8080/";
+      # We create this secret in the Nix store (making it readable by everyone).
+      # DO NOT DO THIS OUTSIDE OF TESTS!!
+      testSecret = pkgs.writeText "qbitUrl" qbitUrl;
+    in
+    {
+      services.qbittorrent = {
+        enable = true;
+        serverConfig.Preferences.WebUI = {
+          Username = "user";
+          # password: "adminadmin" as ByteArray
+          Password_PBKDF2 = "@ByteArray(6DIf26VOpTCYbgNiO6DAFQ==:e6241eaAWGzRotQZvVA5/up9fj5wwSAThLgXI2lVMsYTu1StUgX9MgmElU3Sa/M8fs+zqwZv9URiUOObjqJGNw==)";
+        };
+      };
+
+      services.nemorosa = {
+        enable = true;
+        settings.downloader.client = lib.mkDefault qbitUrl;
+      };
+
+      specialisation.secretSubstition.configuration = {
+        services.nemorosa = {
+          enable = true;
+          settings = {
+            downloader.client = {
+              _secret = toString testSecret;
+            };
+            server.port = 8266;
+          };
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      secretSubst = "${nodes.machine.system.build.toplevel}/specialisation/secretSubstition";
+    in
+    # python
+    ''
+      machine.start()
+
+      # Nemorosa initialization expects an available API connection. So the
+      # service will not start successfully. Do some basic checks on the
+      # console log as an alternative.
+      def test_log(port):
+        machine.wait_for_console_text("Configuration loaded successfully from: /var/lib/nemorosa/config.yaml")
+        machine.wait_for_console_text(f"Starting Nemorosa web server on 127.0.0.1:{port}")
+        machine.wait_for_console_text("Successfully connected to torrent client")
+
+      test_log(8256)
+
+      machine.succeed("${secretSubst}/bin/switch-to-configuration test")
+      test_log(8266)
+    '';
+}
diff --git a/pkgs/by-name/ne/nemorosa/package.nix b/pkgs/by-name/ne/nemorosa/package.nix
index b5c281c146a7..ecdcd70daaf3 100644
--- a/pkgs/by-name/ne/nemorosa/package.nix
+++ b/pkgs/by-name/ne/nemorosa/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  nixosTests,
   python3Packages,
 }:
 
@@ -54,6 +55,10 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "nemorosa" ];
 
+  passthru = {
+    tests.testService = nixosTests.nemorosa;
+  };
+
   meta = {
     description = "Specialized cross-seeding tool designed for music torrents";
     homepage = "https://github.com/KyokoMiki/nemorosa";
