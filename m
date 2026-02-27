From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] nixos/kopia: fix repository mount dependency
Date: Fri, 27 Feb 2026 16:46:38 +0000
Message-ID: <494870.patch.d70e87ea2e4f@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/d70e87ea2e4fc5c8c0e3d16b0287717cc7092569
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/kopia/repository-service.nix | 2 +-
 nixos/tests/kopia.nix                                      | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index 59e4e62f1ab6..6db36e774a0b 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -512,6 +512,7 @@ in
           restartIfChanged = false;
           wants = lib.mkIf needsNetwork [ "network-online.target" ];
           after = lib.mkIf needsNetwork [ "network-online.target" ];
+          unitConfig.RequiresMountsFor = lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
           environment = {
             KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
             KOPIA_CACHE_DIRECTORY = "/var/cache/kopia/${name}";
@@ -530,7 +531,6 @@ in
             ReadWritePaths = lib.optionals (backup.repository ? filesystem) [
               backup.repository.filesystem.path
             ];
-            RequiresMountsFor = lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
             RemainAfterExit = true;
             ExecStart = startScript;
             ExecStop = "${kopiaExe} repository disconnect";
diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index 64060152ea04..878ef701a9dc 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -325,6 +325,12 @@ in
             " | grep -q 'yes'"
         )
 
+    with subtest("service-properties: repository waits for its filesystem mount"):
+        machine.succeed(
+            "systemctl cat kopia-repository-filesystem-basic.service"
+            " | grep -q '^RequiresMountsFor=/var/lib/kopia-repo$'"
+        )
+
     with subtest("with-timer: timer unit is active"):
         machine.require_unit_state("kopia-snapshot-with-timer-default.timer", "active")
 
