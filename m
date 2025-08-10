From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] restic: define streaming backup contract behavior test
Date: Sun, 10 Aug 2025 13:48:17 +0000
Message-ID: <432529.patch.45ecb7307061@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/45ecb73070616f0a6be4d06df20a223927545c6b
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests succeed:
- nix-build -A nixosTests.contracts-fileBackup-restic
- nix-build -A nixosTests.contracts-streamingBackup-restic
- nix-build -A nixosTests.restic
---
 nixos/tests/all-tests.nix                     |  1 +
 .../contracts/streamingBackup/restic.nix      | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 nixos/tests/contracts/streamingBackup/restic.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a02784888808..3a5a25cbb2df 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -406,6 +406,7 @@ in
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
   contracts-fileBackup-restic = runTest ./contracts/fileBackup/restic.nix;
   contracts-secret-hardcodedSecret = runTest ./contracts/secret/hardcodedSecret.nix;
+  contracts-streamingBackup-restic = runTest ./contracts/streamingBackup/restic.nix;
   convos = runTest ./convos.nix;
   corerad = runTest ./corerad.nix;
   corteza = runTest ./corteza.nix;
diff --git a/nixos/tests/contracts/streamingBackup/restic.nix b/nixos/tests/contracts/streamingBackup/restic.nix
new file mode 100644
index 000000000000..3d643a35798e
--- /dev/null
+++ b/nixos/tests/contracts/streamingBackup/restic.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  inherit
+    ((import ../../../modules/contracts/streamingBackup.nix {
+      inherit lib;
+    }).contracts.streamingBackup
+    )
+    behaviorTest
+    ;
+in
+{
+  name = "contracts-streamingBackup-postgresql";
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+  # I tried using the following line but it leads to infinite recursion.
+  # Instead, I made a hacky import. pkgs.callPackage was also giving an
+  # infinite recursion.
+  #
+  #     } // config.contracts.streamingBackup.behaviorTest {
+  #
+  # Maybe the answer is in how [[file:~/Projects/nixpkgs/pkgs/development/cuda-modules/modules/generic/types/default.nix::config.generic.types = {][this]] works.
+}
+// behaviorTest {
+  providerRoot = [
+    "services"
+    "restic"
+    "backups"
+    "mybackup"
+    "streamingBackup"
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
