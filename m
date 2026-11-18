From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.plann: init
Date: Wed, 18 Nov 2026 08:03:14 +0000
Message-ID: <589805.patch.0a7101d10d87@nixpkgs.nixlore.dev>
In-Reply-To: <589805@nixpkgs.nixlore.dev>
References: <589805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589805/commits/0a7101d10d878546e22af021bac851ece0d2c3d1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/plann.nix             | 43 +++++++++++++++++++++++++++++++
 pkgs/by-name/pl/plann/package.nix |  3 +++
 3 files changed, 47 insertions(+)
 create mode 100644 nixos/tests/plann.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 37b49ba22820..cb50d76d2878 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1492,6 +1492,7 @@ in
   pihole-ftl = import ./pihole-ftl { inherit runTest; };
   pinnwand = runTest ./pinnwand.nix;
   pixelfed = import ./web-apps/pixelfed { inherit runTestOn; };
+  plann = import ./plann.nix { inherit pkgs lib; };
   plantuml-server = runTest ./plantuml-server.nix;
   plasma6 = runTest ./plasma6.nix;
   plausible = import ./plausible.nix { inherit runTest; };
diff --git a/nixos/tests/plann.nix b/nixos/tests/plann.nix
new file mode 100644
index 000000000000..ab07c4d4bbd2
--- /dev/null
+++ b/nixos/tests/plann.nix
@@ -0,0 +1,43 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  plannConfig = pkgs.writeText "calendar.yaml" ''
+    default:
+      caldav_url: http://xandikos.local/xandikos/
+      caldav_user: xandikos
+      caldav_pass: snakeOilPassword
+  '';
+in
+
+pkgs.nixosTests.xandikos.extend {
+  modules = [
+    {
+      nodes.xandikos_client =
+        {
+          nodes,
+          ...
+        }:
+        {
+          environment.systemPackages = [
+            pkgs.plann
+          ];
+
+          networking.hosts.${nodes.xandikos_proxy.networking.primaryIPAddress} = [
+            "xandikos.local"
+          ];
+        };
+
+      testScript = lib.mkAfter /* py */ ''
+        with subtest("plann through the proxy"):
+          plann = "plann -c ${plannConfig}"
+          xandikos_client.succeed(f"{plann} list-calendars")
+          xandikos_client.succeed(f"{plann} add todo 'nixpkgs smoke test task'")
+          xandikos_client.succeed(f"{plann} select --all list | grep 'nixpkgs smoke test task'")
+      '';
+    }
+  ];
+}
diff --git a/pkgs/by-name/pl/plann/package.nix b/pkgs/by-name/pl/plann/package.nix
index e1e81efd6f2b..dc00b71e38b0 100644
--- a/pkgs/by-name/pl/plann/package.nix
+++ b/pkgs/by-name/pl/plann/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
 
   # tests
+  nixosTests,
   xandikos,
 }:
 
@@ -59,6 +60,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     xandikos
   ];
 
+  passthru.tests = nixosTests.plann;
+
   meta = {
     description = "Command-line interface to calendars";
     longDescription = ''
