From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/firefox-syncserver: init
Date: Thu, 27 Nov 2025 01:45:24 +0000
Message-ID: <465458.patch.394d76a5e2c6@nixpkgs.nixlore.dev>
In-Reply-To: <465458@nixpkgs.nixlore.dev>
References: <465458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465458/commits/394d76a5e2c654896df5034ac4082f1dbd4e36b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regular tests of this service make it easier to notice when and why it
broke.

(cherry picked from commit 83b9440abb6154b13916dd7557bbd241bb991086)
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/firefox-syncserver.nix | 32 ++++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/tests/firefox-syncserver.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c26c0d48644c..046ba1137e21 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -569,6 +569,7 @@ in
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox-esr-140;
   };
+  firefox-syncserver = runTest ./firefox-syncserver.nix;
   firefoxpwa = runTest ./firefoxpwa.nix;
   firejail = runTest ./firejail.nix;
   firewall = runTest {
diff --git a/nixos/tests/firefox-syncserver.nix b/nixos/tests/firefox-syncserver.nix
new file mode 100644
index 000000000000..04b6fdc88711
--- /dev/null
+++ b/nixos/tests/firefox-syncserver.nix
@@ -0,0 +1,32 @@
+{
+  pkgs,
+  ...
+}:
+
+{
+  name = "firefox-syncserver";
+  nodes.machine = {
+    services.mysql = {
+      enable = true;
+      package = pkgs.mariadb;
+    };
+
+    services.firefox-syncserver = {
+      enable = true;
+      secrets = pkgs.writeText "secret" "this-is-a-test";
+      singleNode = {
+        enable = true;
+        hostname = "firefox-syncserver.local";
+        capacity = 1;
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("firefox-syncserver.service")
+    machine.wait_for_open_port(5000)
+
+    machine.wait_until_succeeds("curl --fail http://127.0.0.1:5000")
+
+  '';
+}
