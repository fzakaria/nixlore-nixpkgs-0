From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixosTests.activemq: init
Date: Sun, 21 Dec 2025 23:56:39 +0000
Message-ID: <473125.patch.8f07183d4451@nixpkgs.nixlore.dev>
In-Reply-To: <473125@nixpkgs.nixlore.dev>
References: <473125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473125/commits/8f07183d44511750457fac8b5e5b1e9f76b33a1f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/activemq.nix             | 29 ++++++++++++++++++++++++++++
 nixos/tests/all-tests.nix            |  1 +
 pkgs/by-name/ac/activemq/package.nix |  5 +++++
 3 files changed, 35 insertions(+)
 create mode 100644 nixos/tests/activemq.nix

diff --git a/nixos/tests/activemq.nix b/nixos/tests/activemq.nix
new file mode 100644
index 000000000000..701f21c4254f
--- /dev/null
+++ b/nixos/tests/activemq.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+
+{
+  name = "activemq";
+  meta.maintainers = [ lib.maintainers.anthonyroussel ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.activemq = {
+        enable = true;
+        package = pkgs.activemq;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("activemq.service")
+
+    with subtest("Check if ports are open"):
+      machine.wait_for_open_port(8161) # http api
+      machine.wait_for_open_port(1883) # mqtt
+      machine.wait_for_open_port(5672) # amqp
+      machine.wait_for_open_port(61613) # stomp
+      machine.wait_for_open_port(61616) # openwire
+
+    with subtest("Check web console"):
+      machine.succeed("curl -sS --fail -u admin:admin http://127.0.0.1:8161/admin/")
+  '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 647f548ba3d3..ccda57fede34 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -197,6 +197,7 @@ in
   activation-perlless = runTest ./activation/perlless.nix;
   activation-template-dropin = runTest ./activation/template-dropin.nix;
   activation-var = runTest ./activation/var.nix;
+  activemq = runTest ./activemq.nix;
   actual = runTest ./actual.nix;
   adguardhome = runTest ./adguardhome.nix;
   aesmd = runTestOn [ "x86_64-linux" ] ./aesmd.nix;
diff --git a/pkgs/by-name/ac/activemq/package.nix b/pkgs/by-name/ac/activemq/package.nix
index e9fbecd9eed8..c6728ce2ba8b 100644
--- a/pkgs/by-name/ac/activemq/package.nix
+++ b/pkgs/by-name/ac/activemq/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  nixosTests,
 }:
 
 let
@@ -29,6 +30,10 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) activemq;
+  };
+
   meta = {
     homepage = "https://activemq.apache.org/";
     description = "Messaging and Integration Patterns server written in Java";
