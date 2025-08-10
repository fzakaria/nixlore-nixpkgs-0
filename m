From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] hardcodedSecret: define behavior test for secret contract
Date: Sun, 10 Aug 2025 13:48:07 +0000
Message-ID: <432529.patch.431ed8ac2ef5@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/431ed8ac2ef5ad334d9378336f0a384928c7c165
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 .../contracts/secret/hardcodedSecret.nix      | 42 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 nixos/tests/contracts/secret/hardcodedSecret.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 58cddfabe0b7..bbcabd37211d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -404,6 +404,7 @@ in
   containers-restart_networking = runTest ./containers-restart_networking.nix;
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
+  contracts-secret-hardcodedSecret = runTest ./contracts/secret/hardcodedSecret.nix;
   convos = runTest ./convos.nix;
   corerad = runTest ./corerad.nix;
   corteza = runTest ./corteza.nix;
diff --git a/nixos/tests/contracts/secret/hardcodedSecret.nix b/nixos/tests/contracts/secret/hardcodedSecret.nix
new file mode 100644
index 000000000000..8125f131b6f4
--- /dev/null
+++ b/nixos/tests/contracts/secret/hardcodedSecret.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  inherit
+    ((import ../../../modules/contracts/secret.nix {
+      inherit lib;
+    }).contracts.secret
+    )
+    behaviorTest
+    ;
+in
+{
+  name = "contracts-filebackup-restic";
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+  # I tried using the following line but it leads to infinite recursion.
+  # Instead, I made a hacky import. pkgs.callPackage was also giving an
+  # infinite recursion.
+  #
+  #     } // config.contracts.secret.behaviorTest {
+  #
+}
+// behaviorTest {
+  providerRoot = [
+    "testing"
+    "hardcodedSecret"
+    "mysecret"
+    "secret"
+  ];
+  extraModules = [
+    ../../../modules/testing/hardcodedSecret.nix
+    (
+      { config, ... }:
+      {
+        testing.hardcodedSecret.mysecret.content = config.test.content;
+      }
+    )
+  ];
+}
