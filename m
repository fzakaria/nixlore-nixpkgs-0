From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/esphome-dashboard: rename nixosTests.esphome -> nixosTests.esphome-dashboard
Date: Thu, 13 Nov 2025 01:13:30 +0000
Message-ID: <461102.patch.db9ef9d01d86@nixpkgs.nixlore.dev>
In-Reply-To: <461102@nixpkgs.nixlore.dev>
References: <461102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461102/commits/db9ef9d01d8656bfe176469448105da00c8a6b73
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  2 +-
 nixos/tests/esphome-dashboard.nix   | 42 +++++++++++++++++++++++++++++
 nixos/tests/esphome.nix             | 42 -----------------------------
 pkgs/by-name/es/esphome/package.nix |  2 +-
 4 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 nixos/tests/esphome-dashboard.nix
 delete mode 100644 nixos/tests/esphome.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 63860c1e397d..57af9bd5db9c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -522,7 +522,7 @@ in
   };
   ergo = runTest ./ergo.nix;
   ergochat = runTest ./ergochat.nix;
-  esphome = runTest ./esphome.nix;
+  esphome-dashboard = runTest ./esphome-dashboard.nix;
   etc = pkgs.callPackage ../modules/system/etc/test.nix { inherit evalMinimalConfig; };
   etcd = import ./etcd/default.nix { inherit pkgs runTest; };
   etebase-server = runTest ./etebase-server.nix;
diff --git a/nixos/tests/esphome-dashboard.nix b/nixos/tests/esphome-dashboard.nix
new file mode 100644
index 000000000000..46c8aab04534
--- /dev/null
+++ b/nixos/tests/esphome-dashboard.nix
@@ -0,0 +1,42 @@
+{ pkgs, lib, ... }:
+
+let
+  testPort = 6052;
+  unixSocket = "/run/esphome/esphome.sock";
+in
+{
+  name = "esphome-dashboard";
+  meta.maintainers = with lib.maintainers; [ oddlama ];
+
+  nodes = {
+    esphomeTcp =
+      { ... }:
+      {
+        services.esphome = {
+          enable = true;
+          port = testPort;
+          address = "0.0.0.0";
+          openFirewall = true;
+        };
+      };
+
+    esphomeUnix =
+      { ... }:
+      {
+        services.esphome = {
+          enable = true;
+          enableUnixSocket = true;
+        };
+      };
+  };
+
+  testScript = ''
+    esphomeTcp.wait_for_unit("esphome.service")
+    esphomeTcp.wait_for_open_port(${toString testPort})
+    esphomeTcp.succeed("curl --fail http://localhost:${toString testPort}/")
+
+    esphomeUnix.wait_for_unit("esphome.service")
+    esphomeUnix.wait_for_file("${unixSocket}")
+    esphomeUnix.succeed("curl --fail --unix-socket ${unixSocket} http://localhost/")
+  '';
+}
diff --git a/nixos/tests/esphome.nix b/nixos/tests/esphome.nix
deleted file mode 100644
index 8a84213f971d..000000000000
--- a/nixos/tests/esphome.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ pkgs, lib, ... }:
-
-let
-  testPort = 6052;
-  unixSocket = "/run/esphome/esphome.sock";
-in
-{
-  name = "esphome";
-  meta.maintainers = with lib.maintainers; [ oddlama ];
-
-  nodes = {
-    esphomeTcp =
-      { ... }:
-      {
-        services.esphome = {
-          enable = true;
-          port = testPort;
-          address = "0.0.0.0";
-          openFirewall = true;
-        };
-      };
-
-    esphomeUnix =
-      { ... }:
-      {
-        services.esphome = {
-          enable = true;
-          enableUnixSocket = true;
-        };
-      };
-  };
-
-  testScript = ''
-    esphomeTcp.wait_for_unit("esphome.service")
-    esphomeTcp.wait_for_open_port(${toString testPort})
-    esphomeTcp.succeed("curl --fail http://localhost:${toString testPort}/")
-
-    esphomeUnix.wait_for_unit("esphome.service")
-    esphomeUnix.wait_for_file("${unixSocket}")
-    esphomeUnix.succeed("curl --fail --unix-socket ${unixSocket} http://localhost/")
-  '';
-}
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 2575593d575a..9937d72aa04a 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -179,7 +179,7 @@ python.pkgs.buildPythonApplication rec {
   passthru = {
     dashboard = python.pkgs.esphome-dashboard;
     updateScript = callPackage ./update.nix { };
-    tests = { inherit (nixosTests) esphome; };
+    tests = { inherit (nixosTests) esphome-dashboard; };
   };
 
   meta = {
