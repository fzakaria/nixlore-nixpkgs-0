From: "zsuper" <piyushkumbhare10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/bore: init
Date: Fri, 19 Dec 2025 11:13:20 +0000
Message-ID: <472353.patch.8c2fbc4d306c@nixpkgs.nixlore.dev>
In-Reply-To: <472353@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353/commits/8c2fbc4d306c0b24dc51120f243575b4abc39b09
X-GitHub-Login: zSuperx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/bore.nix      | 65 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 nixos/tests/bore.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8ab11239fadf..2f2219de44c6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -307,6 +307,7 @@ in
   boot-stage1 = runTest ./boot-stage1.nix;
   boot-stage2 = runTest ./boot-stage2.nix;
   bootspec = handleTestOn [ "x86_64-linux" ] ./bootspec.nix { };
+  bore = runTest ./bore.nix;
   borgbackup = runTest ./borgbackup.nix;
   borgmatic = runTest ./borgmatic.nix;
   botamusique = runTest ./botamusique.nix;
diff --git a/nixos/tests/bore.nix b/nixos/tests/bore.nix
new file mode 100644
index 000000000000..307cbe2345ba
--- /dev/null
+++ b/nixos/tests/bore.nix
@@ -0,0 +1,65 @@
+{
+  name = "bore";
+
+  nodes = {
+    serverStandalone = {
+      services.bore = {
+        server = {
+          example.enable = true;
+        };
+      };
+    };
+
+    bothStandard = {
+      services.bore = {
+        server.example.enable = true;
+
+        local.example = {
+          enable = true;
+          to = "0.0.0.0";
+          local-port = 3000;
+          remote-port = 4000;
+        };
+      };
+    };
+
+    bothWithSecret =
+      { pkgs, ... }:
+      {
+        services.bore = {
+          server.example = {
+            secretFile = pkgs.writeText "server-secret" "super-secret-message!";
+            enable = true;
+          };
+
+          local.example = {
+            enable = true;
+            to = "0.0.0.0";
+            local-port = 3000;
+            remote-port = 4000;
+            secretFile = pkgs.writeText "local-secret" "super-secret-message!";
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    with subtest("Standalone server"):
+      serverStandalone.wait_for_unit("bore-server-example.service")
+      serverStandalone.wait_for_open_port(7835, "0.0.0.0")
+
+    with subtest("Server & Proxy running together"):
+      bothStandard.wait_for_unit("bore-server-example.service")
+      bothStandard.wait_for_open_port(7835, "0.0.0.0")
+
+      bothStandard.wait_for_unit("bore-local-example.service")
+      bothStandard.wait_for_open_port(4000, "0.0.0.0")
+
+    with subtest("Server & Proxy + authentication secret"):
+      bothWithSecret.wait_for_unit("bore-server-example.service")
+      bothWithSecret.wait_for_open_port(7835, "0.0.0.0")
+
+      bothWithSecret.wait_for_unit("bore-local-example.service")
+      bothWithSecret.wait_for_open_port(4000, "0.0.0.0")
+  '';
+}
