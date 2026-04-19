From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.nixos-test-driver.skip-typecheck: init
Date: Sun, 19 Apr 2026 12:38:51 +0000
Message-ID: <511380.patch.7d7a9f2257de@nixpkgs.nixlore.dev>
In-Reply-To: <511380@nixpkgs.nixlore.dev>
References: <511380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511380/commits/7d7a9f2257de11b158962bd1b23733f385793dbe
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple regression test for https://github.com/NixOS/nixpkgs/pull/511225
---
 nixos/tests/all-tests.nix                     |  1 +
 .../nixos-test-driver/skip-typecheck.nix      | 21 +++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 nixos/tests/nixos-test-driver/skip-typecheck.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 767da3a67b16..f6093eb7e14a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -152,6 +152,7 @@ in
     ssh-backdoor = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/ssh-backdoor.nix;
     console-log = runTest ./nixos-test-driver/console-log.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
+    skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
     driver-timeout =
       pkgs.runCommand "ensure-timeout-induced-failure"
         {
diff --git a/nixos/tests/nixos-test-driver/skip-typecheck.nix b/nixos/tests/nixos-test-driver/skip-typecheck.nix
new file mode 100644
index 000000000000..b36e4a819693
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/skip-typecheck.nix
@@ -0,0 +1,21 @@
+/**
+  nixosTests.simple, but with skipTypeCheck.
+  This catches regressions in the wiring, e.g.
+  https://github.com/NixOS/nixpkgs/pull/511225
+*/
+{
+  name = "skip-typecheck";
+  meta = {
+    maintainers = [ ];
+  };
+
+  skipTypeCheck = true;
+
+  nodes.machine = { };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.shutdown()
+  '';
+}
