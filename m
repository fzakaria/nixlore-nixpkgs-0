From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/darling: add module and test
Date: Sun, 02 Aug 2026 10:03:39 +0000
Message-ID: <548378.patch.6eefb2434096@nixpkgs.nixlore.dev>
In-Reply-To: <548378@nixpkgs.nixlore.dev>
References: <548378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548378/commits/6eefb24340962dbd9ec1490f407550a529a7a963
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/darling.nix | 27 ++++++++++++++++
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/darling.nix            | 52 ++++++++++++++++++++++++++++++
 4 files changed, 81 insertions(+)
 create mode 100644 nixos/modules/programs/darling.nix
 create mode 100644 nixos/tests/darling.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8640bb985aac..7d17feffffee 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -205,6 +205,7 @@
   ./programs/corefreq.nix
   ./programs/cpu-energy-meter.nix
   ./programs/criu.nix
+  ./programs/darling.nix
   ./programs/dconf.nix
   ./programs/devenv.nix
   ./programs/digitalbitbox/default.nix
diff --git a/nixos/modules/programs/darling.nix b/nixos/modules/programs/darling.nix
new file mode 100644
index 000000000000..fc9a56e1165b
--- /dev/null
+++ b/nixos/modules/programs/darling.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.darling;
+in
+{
+  options = {
+    programs.darling = {
+      enable = lib.mkEnableOption "Darling, a Darwin/macOS compatibility layer for Linux";
+      package = lib.mkPackageOption pkgs "darling" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.wrappers.darling = {
+      source = lib.getExe cfg.package;
+      owner = "root";
+      group = "root";
+      setuid = true;
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e4a285debfab..96f17a046922 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -540,6 +540,7 @@ in
   custom-ca = import ./custom-ca.nix { inherit pkgs runTest; };
   cyrus-imap = runTest ./cyrus-imap.nix;
   dae = runTest ./dae.nix;
+  darling = handleTest ./darling.nix { };
   darling-dmg = runTest ./darling-dmg.nix;
   dashy = runTest ./web-apps/dashy.nix;
   davis = runTest ./davis.nix;
diff --git a/nixos/tests/darling.nix b/nixos/tests/darling.nix
new file mode 100644
index 000000000000..9b7e379e97b1
--- /dev/null
+++ b/nixos/tests/darling.nix
@@ -0,0 +1,52 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+
+  let
+    # Well, we _can_ cross-compile from Linux :)
+    hello =
+      pkgs.runCommand "hello"
+        {
+          sdk = "${pkgs.darling.sdk}/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk";
+          nativeBuildInputs = with pkgs.llvmPackages; [
+            clang-unwrapped
+            lld
+          ];
+          src = pkgs.writeText "hello.c" ''
+            #include <stdio.h>
+            int main() {
+              printf("Hello, Darling!\n");
+              return 0;
+            }
+          '';
+        }
+        ''
+          clang \
+            -target x86_64-apple-darwin \
+            -fuse-ld=lld \
+            -nostdinc -nostdlib \
+            -mmacosx-version-min=10.15 \
+            --sysroot $sdk \
+            -isystem $sdk/usr/include \
+            -L $sdk/usr/lib -lSystem \
+            $src -o $out
+        '';
+  in
+  {
+    name = "darling";
+
+    meta.maintainers = with lib.maintainers; [ kirillrdy ];
+
+    nodes.machine = {
+      programs.darling.enable = true;
+    };
+
+    testScript = ''
+      start_all()
+
+      # Darling holds stdout until the server is shutdown
+      machine.succeed("darling ${hello} >hello.out")
+      machine.succeed("grep Hello hello.out")
+      machine.succeed("darling shutdown")
+    '';
+  }
+)
