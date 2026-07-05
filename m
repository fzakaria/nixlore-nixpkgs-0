From: "david" <david@yoctobyte.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/esphome-device-builder: add test
Date: Sun, 05 Jul 2026 15:34:43 +0000
Message-ID: <538707.patch.0d7867cc5b8e@nixpkgs.nixlore.dev>
In-Reply-To: <538707@nixpkgs.nixlore.dev>
References: <538707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538707/commits/0d7867cc5b8e9acdd32d6c881bf6c7b9105fec63
X-GitHub-Login: DavidvtWout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/esphome-device-builder.nix        | 26 +++++++++++++++++++
 .../es/esphome-device-builder/package.nix     |  2 ++
 3 files changed, 29 insertions(+)
 create mode 100644 nixos/tests/esphome-device-builder.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2a92d910a25a..9b943bb87e86 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -558,6 +558,7 @@ in
     inherit runTest;
   };
   esphome = runTest ./esphome.nix;
+  esphome-device-builder = runTest ./esphome-device-builder.nix;
   etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
   etcd = import ./etcd/default.nix { inherit pkgs runTest; };
   etebase-server = runTest ./etebase-server.nix;
diff --git a/nixos/tests/esphome-device-builder.nix b/nixos/tests/esphome-device-builder.nix
new file mode 100644
index 000000000000..594bfb3d9a3b
--- /dev/null
+++ b/nixos/tests/esphome-device-builder.nix
@@ -0,0 +1,26 @@
+{ pkgs, lib, ... }:
+
+let
+  testPort = 6052;
+in
+{
+  name = "esphome-device-builder";
+  meta.maintainers = with lib.maintainers; [ DavidvtWout ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.esphome-device-builder = {
+        enable = true;
+        port = testPort;
+        address = "0.0.0.0";
+        openFirewall = true;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("esphome-device-builder.service")
+    machine.wait_for_open_port(${toString testPort})
+    machine.succeed("curl --fail http://localhost:${toString testPort}/")
+  '';
+}
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 6196c7ddc37d..93db2f529f75 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -3,6 +3,7 @@
   esphome,
   fetchFromGitHub,
   python3Packages,
+  nixosTests,
 }:
 
 python3Packages.buildPythonApplication (
@@ -50,6 +51,7 @@ python3Packages.buildPythonApplication (
 
     passthru = {
       pythonPath = python3Packages.makePythonPath dependencies;
+      tests = { inherit (nixosTests) esphome-device-builder; };
     };
 
     __structuredAttrs = true;
