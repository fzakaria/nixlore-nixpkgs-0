From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] contracts: add demo for fileBackup
Date: Tue, 19 May 2026 20:35:49 +0000
Message-ID: <522054.patch.aed52a3be115@nixpkgs.nixlore.dev>
In-Reply-To: <522054@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054/commits/aed52a3be115c003414e6179660b489e9499987f
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/contracts/default.nix         |   1 +
 nixos/tests/contracts/fileBackup/demo.nix | 110 ++++++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 nixos/tests/contracts/fileBackup/demo.nix

diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
index 358d9d95ac03..f44b4c363717 100644
--- a/nixos/tests/contracts/default.nix
+++ b/nixos/tests/contracts/default.nix
@@ -11,5 +11,6 @@
        <contract name>-<provider name> = runTest ./<contract name>/<provider name>.nix
   */
   fileBackup-borgbackup = runTest ./fileBackup/borgbackup.nix;
+  fileBackup-demo = runTest ./fileBackup/demo.nix;
   fileBackup-restic = runTest ./fileBackup/restic.nix;
 }
diff --git a/nixos/tests/contracts/fileBackup/demo.nix b/nixos/tests/contracts/fileBackup/demo.nix
new file mode 100644
index 000000000000..d633248ce5fa
--- /dev/null
+++ b/nixos/tests/contracts/fileBackup/demo.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  mkResticConfig = name: input: {
+    initialize = true;
+    repository = "/opt/restic-repos/${name}";
+    passwordFile = "${pkgs.writeText "password" "restic-${name}-password"}";
+
+    # fileBackup contract wiring
+    fileBackupContract.input = input;
+  };
+
+  mkBorgBackupConfig = name: input: {
+    doInit = true;
+    repo = "/opt/borgbackup-repos/${name}";
+    encryption.mode = "repokey";
+    encryption.passphrase = "${pkgs.writeText "password" "borgbackup-${name}-password"}";
+    environment.BORG_BASE_DIR = "/opt/borgbackup/${name}";
+    readWritePaths = [ "/opt/borgbackup/${name}" ];
+
+    # fileBackup contract wiring
+    fileBackupContract.input = input;
+  };
+in
+{
+  name = "contract_fileBackup_demo";
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+
+  nodes.machine =
+    { config, ... }:
+    {
+      services.nextcloud = {
+        enable = true;
+        hostName = "nextcloud.example.com";
+        database.createLocally = true;
+        config = {
+          adminpassFile = "${pkgs.writeText "password" "nextcloud-password"}";
+          dbtype = "sqlite";
+        };
+      };
+
+      services.home-assistant = {
+        enable = true;
+      };
+
+      systemd.tmpfiles.rules =
+        let
+          homeAssistantUser = config.services.restic.backups."home-assistant".fileBackupContract.input.user;
+          nextcloudUser = config.services.restic.backups."nextcloud".fileBackupContract.input.user;
+        in
+        [
+          # # Repo directories for restic
+          "d /opt/restic-repos/home-assistant 0750 ${homeAssistantUser} root - -"
+          "d /opt/restic-repos/nextcloud 0750 ${nextcloudUser} root - -"
+
+          # Repo directories for borgbackup
+          "d /opt/borgbackup-repos/home-assistant 0750 ${homeAssistantUser} root - -"
+          "d /opt/borgbackup-repos/nextcloud 0750 ${nextcloudUser} root - -"
+
+          # State directories for borgbackup
+          "d /opt/borgbackup/home-assistant 0750 ${homeAssistantUser} root - -"
+          "d /opt/borgbackup/nextcloud 0750 ${nextcloudUser} root - -"
+        ];
+
+      services.restic.backups."home-assistant" =
+        mkResticConfig "home-assistant" config.services.home-assistant.fileBackupContract.input;
+
+      services.borgbackup.jobs."home-assistant" =
+        mkBorgBackupConfig "home-assistant" config.services.home-assistant.fileBackupContract.input;
+
+      services.restic.backups."nextcloud" =
+        mkResticConfig "nextcloud" config.services.nextcloud.fileBackupContract.input;
+
+      services.borgbackup.jobs."nextcloud" =
+        mkBorgBackupConfig "nextcloud" config.services.nextcloud.fileBackupContract.input;
+
+      environment.systemPackages = [
+        # fileBackup contract wiring
+        config.services.restic.backups."home-assistant".fileBackupContract.output.script
+        config.services.borgbackup.jobs."home-assistant".fileBackupContract.output.script
+        config.services.restic.backups."nextcloud".fileBackupContract.output.script
+        config.services.borgbackup.jobs."nextcloud".fileBackupContract.output.script
+      ];
+    };
+
+  testScript = ''
+    machine.start()
+
+    with subtest("home-assistant"):
+        machine.wait_for_unit("home-assistant.service")
+
+        machine.succeed("restic-home-assistant backup")
+        print(machine.succeed("restic-home-assistant snapshots"))
+
+        machine.succeed("borgbackup-home-assistant backup")
+        print(machine.succeed("borgbackup-home-assistant snapshots"))
+
+    with subtest("nextcloud"):
+        machine.wait_for_unit("phpfpm-nextcloud.service")
+
+        machine.succeed("restic-nextcloud backup")
+        print(machine.succeed("restic-nextcloud snapshots"))
+
+        machine.succeed("borgbackup-nextcloud backup")
+        print(machine.succeed("borgbackup-nextcloud snapshots"))
+  '';
+}
