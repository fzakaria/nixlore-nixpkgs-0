From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] restic: define file backup contract behavior test
Date: Fri, 30 Jan 2026 20:04:56 +0000
Message-ID: <485453.patch.4df3c48d5887@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/4df3c48d5887f1a9ea212b5320c2fd57c47525f4
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/contracts/filebackup/restic.nix | 37 +++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/tests/contracts/filebackup/restic.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0386bc7e571b..c323fd5bd7fc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -404,6 +404,7 @@ in
   containers-restart_networking = runTest ./containers-restart_networking.nix;
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
+  contracts-filebackup-restic = runTest ./contracts/filebackup/restic.nix;
   contracts-secrets-hardcoded-secret = runTest ./contracts/secrets/hardcoded-secret.nix;
   convos = runTest ./convos.nix;
   corerad = runTest ./corerad.nix;
diff --git a/nixos/tests/contracts/filebackup/restic.nix b/nixos/tests/contracts/filebackup/restic.nix
new file mode 100644
index 000000000000..202bd335e2d2
--- /dev/null
+++ b/nixos/tests/contracts/filebackup/restic.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+lib.contracts.filebackup.behaviorTest {
+  name = "contracts-filebackup-restic";
+  providerRoot = [
+    "services"
+    "restic"
+    "fileBackups"
+    "mybackup"
+  ];
+  extraModules = [
+    ../../../modules/services/backup/restic.nix
+    (
+      { config, ... }:
+      {
+        systemd.tmpfiles.rules = [
+          "d '${config.test.repository}' 0750 ${config.test.username} root - -"
+        ];
+
+        services.restic.fileBackups.mybackup = {
+          providerOptions = {
+            inherit (config.test) repository;
+            passwordFile = toString (pkgs.writeText "password" "password");
+            initialize = true;
+          };
+        };
+      }
+    )
+  ];
+}
+// {
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+}
