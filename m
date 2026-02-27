From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] nixos/kopia: require policy import before snapshots
Date: Fri, 27 Feb 2026 16:46:42 +0000
Message-ID: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/fc76e9d4f6bd8ecc9868011542e990218ac0d8fc
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/backup/kopia/helpers.nix | 21 +++++++++++++++++++
 .../services/backup/kopia/policy-service.nix  | 16 ++------------
 .../backup/kopia/snapshot-service.nix         | 11 ++++++----
 3 files changed, 30 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
index 35a7d3dbc503..f9301e2459e8 100644
--- a/nixos/modules/services/backup/kopia/helpers.nix
+++ b/nixos/modules/services/backup/kopia/helpers.nix
@@ -19,4 +19,25 @@ rec {
   snapshotTarget =
     backup: snapshot:
     "${resolveSourceUser backup snapshot}@${resolveSourceHost snapshot}:${resolveSourcePath snapshot}";
+
+  # Policies that will be passed to `kopia policy import`: the union of the
+  # per-snapshot `policy` sugar and the explicit `policies.entries`, with the
+  # latter taking precedence.
+  effectivePolicies =
+    backup:
+    let
+      snapshotPolicyEntries = lib.foldl' lib.mergeAttrs { } (
+        lib.mapAttrsToList (
+          _: snapshot:
+          lib.optionalAttrs (snapshot.policy != { }) {
+            ${snapshotTarget backup snapshot} = snapshot.policy;
+          }
+        ) backup.snapshots
+      );
+    in
+    lib.recursiveUpdate snapshotPolicyEntries backup.policies.entries;
+
+  # Whether the backup needs a policy-import unit. Declarative mode needs one
+  # even with no declared policies, so that it can delete all existing ones.
+  hasPolicyService = backup: effectivePolicies backup != { } || backup.policies.declarative;
 }
diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
index 92e8a2b29d7b..310459ac1fef 100644
--- a/nixos/modules/services/backup/kopia/policy-service.nix
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -56,19 +56,7 @@ in
 
   config =
     let
-      effectivePolicies =
-        backup:
-        let
-          snapshotPolicyEntries = lib.foldl' lib.mergeAttrs { } (
-            lib.mapAttrsToList (
-              _: snapshot:
-              lib.optionalAttrs (snapshot.policy != { }) {
-                ${helpers.snapshotTarget backup snapshot} = snapshot.policy;
-              }
-            ) backup.snapshots
-          );
-        in
-        lib.recursiveUpdate snapshotPolicyEntries backup.policies.entries;
+      effectivePolicies = helpers.effectivePolicies;
 
       # Snapshots whose `policy` field would collide in `policies.entries`
       # because they resolve to the same `user@host:/path` source identifier.
@@ -139,6 +127,6 @@ in
               --from-file=${policyFile}
           '';
         }
-      ) (lib.filterAttrs (_: backup: effectivePolicies backup != { } || backup.policies.declarative) cfg.backups);
+      ) (lib.filterAttrs (_: helpers.hasPolicyService) cfg.backups);
     };
 }
diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
index 955e9330ed61..4654246d676a 100644
--- a/nixos/modules/services/backup/kopia/snapshot-service.nix
+++ b/nixos/modules/services/backup/kopia/snapshot-service.nix
@@ -209,6 +209,7 @@ in
           kopiaExe = lib.getExe cfg.package;
           user = helpers.resolveOsUser backup snapshot;
           source = helpers.snapshotTarget backup snapshot;
+          policyUnit = "kopia-policy-${backupName}.service";
           extraArgs = lib.concatStringsSep " " (
             [ "--override-source=${lib.escapeShellArg source}" ]
             ++ map lib.escapeShellArg snapshot.extraSnapshotArgs
@@ -217,12 +218,14 @@ in
         {
           "kopia-snapshot-${backupName}-${snapName}" = {
             description = "Kopia snapshot ${snapName} for ${backupName}";
-            requires = [ "kopia-repository-${backupName}.service" ];
-            wants = [ "kopia-policy-${backupName}.service" ];
+            requires = [
+              "kopia-repository-${backupName}.service"
+            ]
+            ++ lib.optional (helpers.hasPolicyService backup) policyUnit;
             after = [
               "kopia-repository-${backupName}.service"
-              "kopia-policy-${backupName}.service"
-            ];
+            ]
+            ++ lib.optional (helpers.hasPolicyService backup) policyUnit;
             environment = {
               KOPIA_CONFIG_PATH = "/var/lib/kopia/${backupName}/repository.config";
               KOPIA_CACHE_DIRECTORY = "/var/cache/kopia/${backupName}";
