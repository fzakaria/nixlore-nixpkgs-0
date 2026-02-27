From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] nixos/kopia: treefmt
Date: Fri, 27 Feb 2026 16:46:34 +0000
Message-ID: <494870.patch.bc3edb1eb1b3@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/bc3edb1eb1b353193b3b1f5c01e8469b1512ff3a
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  2 +-
 .../modules/services/backup/kopia/helpers.nix |  6 +-
 .../services/backup/kopia/policy-service.nix  | 78 +++++++++----------
 .../backup/kopia/repository-service.nix       |  4 +-
 4 files changed, 42 insertions(+), 48 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2c8f725561af..154c88b45a6e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -479,8 +479,8 @@
   ./services/backup/duplicati.nix
   ./services/backup/duplicity.nix
   ./services/backup/kopia/default.nix
-  ./services/backup/kopia/repository-service.nix
   ./services/backup/kopia/policy-service.nix
+  ./services/backup/kopia/repository-service.nix
   ./services/backup/kopia/snapshot-service.nix
   ./services/backup/kopia/web-service.nix
   ./services/backup/libvirtd-autosnapshot.nix
diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
index ded0bb5c3d80..35a7d3dbc503 100644
--- a/nixos/modules/services/backup/kopia/helpers.nix
+++ b/nixos/modules/services/backup/kopia/helpers.nix
@@ -7,12 +7,10 @@ rec {
     if snapshot.source.user != null then snapshot.source.user else resolveOsUser backup snapshot;
 
   resolveSourceHost =
-    snapshot:
-    if snapshot.source.host != null then snapshot.source.host else config.networking.hostName;
+    snapshot: if snapshot.source.host != null then snapshot.source.host else config.networking.hostName;
 
   resolveSourcePath =
-    snapshot:
-    if snapshot.source.path != null then snapshot.source.path else snapshot.path;
+    snapshot: if snapshot.source.path != null then snapshot.source.path else snapshot.path;
 
   # The triple kopia uses for snapshot source identifiers (and matching policy
   # targets). Passed via `kopia snapshot create --override-source=...` so the
diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
index 12c4726db3a2..492d5816c56c 100644
--- a/nixos/modules/services/backup/kopia/policy-service.nix
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -71,44 +71,42 @@ in
         lib.recursiveUpdate snapshotPolicyEntries backup.policies.entries;
     in
     lib.mkIf (cfg.backups != { }) {
-    systemd.services = lib.mapAttrs' (
-      name: backup:
-      let
-        kopiaExe = lib.getExe cfg.package;
-        policies = effectivePolicies backup;
-        policyFile = pkgs.writeText "kopia-policy-${name}.json" (
-          builtins.toJSON policies
-        );
-      in
-      lib.nameValuePair "kopia-policy-${name}" {
-        description = "Kopia policy import for ${name}";
-        requires = [ "kopia-repository-${name}.service" ];
-        after = [ "kopia-repository-${name}.service" ];
-        wantedBy = [ "multi-user.target" ];
-        environment = {
-          KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
-        };
-        serviceConfig = {
-          Type = "oneshot";
-          RemainAfterExit = true;
-          User = backup.user;
-          StateDirectory = "kopia/${name}";
-          PrivateTmp = true;
-          NoNewPrivileges = true;
-          ProtectSystem = "strict";
-          ReadWritePaths = [
-            "/var/lib/kopia/${name}"
-          ]
-          ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
-        };
-        script = ''
-          set -euo pipefail
-          export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
-          ${kopiaExe} policy import \
-            ${lib.optionalString backup.policies.declarative "--delete-other-policies"} \
-            --from-file=${policyFile}
-        '';
-      }
-    ) (lib.filterAttrs (_: backup: effectivePolicies backup != { }) cfg.backups);
-  };
+      systemd.services = lib.mapAttrs' (
+        name: backup:
+        let
+          kopiaExe = lib.getExe cfg.package;
+          policies = effectivePolicies backup;
+          policyFile = pkgs.writeText "kopia-policy-${name}.json" (builtins.toJSON policies);
+        in
+        lib.nameValuePair "kopia-policy-${name}" {
+          description = "Kopia policy import for ${name}";
+          requires = [ "kopia-repository-${name}.service" ];
+          after = [ "kopia-repository-${name}.service" ];
+          wantedBy = [ "multi-user.target" ];
+          environment = {
+            KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+          };
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            User = backup.user;
+            StateDirectory = "kopia/${name}";
+            PrivateTmp = true;
+            NoNewPrivileges = true;
+            ProtectSystem = "strict";
+            ReadWritePaths = [
+              "/var/lib/kopia/${name}"
+            ]
+            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+          };
+          script = ''
+            set -euo pipefail
+            export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+            ${kopiaExe} policy import \
+              ${lib.optionalString backup.policies.declarative "--delete-other-policies"} \
+              --from-file=${policyFile}
+          '';
+        }
+      ) (lib.filterAttrs (_: backup: effectivePolicies backup != { }) cfg.backups);
+    };
 }
diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index a1067eb08eef..98b4547103d0 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -526,9 +526,7 @@ in
               "/var/lib/kopia/${name}"
             ]
             ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
-            RequiresMountsFor = lib.optional (
-              backup.repository ? filesystem
-            ) backup.repository.filesystem.path;
+            RequiresMountsFor = lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
             RemainAfterExit = true;
             ExecStart = startScript;
             ExecStop = "${kopiaExe} repository disconnect";
