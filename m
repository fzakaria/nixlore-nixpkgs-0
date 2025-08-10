From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] restic: define file backup contract behavior test
Date: Sun, 10 Aug 2025 13:48:12 +0000
Message-ID: <432529.patch.248fc718aee5@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/248fc718aee51b4076fc8b69bb0a9ade7040bbcc
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests succeed:
- nix-build -A nixosTests.contracts-fileBackup-restic
- nix-build -A nixosTests.restic
---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/contracts/fileBackup/restic.nix | 51 +++++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 nixos/tests/contracts/fileBackup/restic.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bbcabd37211d..a02784888808 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -404,6 +404,7 @@ in
   containers-restart_networking = runTest ./containers-restart_networking.nix;
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
+  contracts-fileBackup-restic = runTest ./contracts/fileBackup/restic.nix;
   contracts-secret-hardcodedSecret = runTest ./contracts/secret/hardcodedSecret.nix;
   convos = runTest ./convos.nix;
   corerad = runTest ./corerad.nix;
diff --git a/nixos/tests/contracts/fileBackup/restic.nix b/nixos/tests/contracts/fileBackup/restic.nix
new file mode 100644
index 000000000000..bc6a88e12a3c
--- /dev/null
+++ b/nixos/tests/contracts/fileBackup/restic.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  inherit
+    ((import ../../../modules/contracts/fileBackup.nix {
+      inherit lib;
+    }).contracts.fileBackup
+    )
+    behaviorTest
+    ;
+in
+{
+  name = "contracts-fileBackup-restic";
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+  # I tried using the following line but it leads to infinite recursion.
+  # Instead, I made a hacky import. pkgs.callPackage was also giving an
+  # infinite recursion.
+  #
+  #     } // config.contracts.fileBackup.behaviorTest {
+  #
+  # Maybe the answer is in how [[file:~/Projects/nixpkgs/pkgs/development/cuda-modules/modules/generic/types/default.nix::config.generic.types = {][this]] works.
+}
+// behaviorTest {
+  providerRoot = [
+    "services"
+    "restic"
+    "backups"
+    "mybackup"
+    "fileBackup"
+  ];
+  extraModules = [
+    (
+      { config, ... }:
+      {
+        systemd.tmpfiles.rules = [
+          "d '${config.test.repository}' 0750 ${config.test.username} root - -"
+        ];
+
+        services.restic.backups.mybackup = {
+          inherit (config.test) repository;
+          passwordFile = toString (pkgs.writeText "password" "password");
+          initialize = true;
+        };
+      }
+    )
+  ];
+}
