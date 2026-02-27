From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] nixos/kopia: auto-derive per-snapshot policies into policies.entries
Date: Fri, 27 Feb 2026 16:46:27 +0000
Message-ID: <494870.patch.0264a2a4a5ec@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/0264a2a4a5ec4bf8e47bfcd31488dcb9097229f0
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 3 of the refactor.
Adds `snapshot.policy`, folded into `policies.entries` keyed by the
snapshot's source identifier via `lib.recursiveUpdate`. Explicit
`policies.entries` win on conflict. Factors target-string and source
resolution into helpers.nix.
---
 .../modules/services/backup/kopia/helpers.nix | 24 +++++++++++++++++
 .../services/backup/kopia/policy-service.nix  | 24 ++++++++++++++---
 .../backup/kopia/snapshot-service.nix         | 27 ++++++++++++++-----
 nixos/tests/kopia.nix                         | 18 +++++++++++++
 4 files changed, 84 insertions(+), 9 deletions(-)
 create mode 100644 nixos/modules/services/backup/kopia/helpers.nix

diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
new file mode 100644
index 000000000000..ded0bb5c3d80
--- /dev/null
+++ b/nixos/modules/services/backup/kopia/helpers.nix
@@ -0,0 +1,24 @@
+{ lib, config }:
+rec {
+  resolveOsUser = backup: snapshot: if snapshot.user != null then snapshot.user else backup.user;
+
+  resolveSourceUser =
+    backup: snapshot:
+    if snapshot.source.user != null then snapshot.source.user else resolveOsUser backup snapshot;
+
+  resolveSourceHost =
+    snapshot:
+    if snapshot.source.host != null then snapshot.source.host else config.networking.hostName;
+
+  resolveSourcePath =
+    snapshot:
+    if snapshot.source.path != null then snapshot.source.path else snapshot.path;
+
+  # The triple kopia uses for snapshot source identifiers (and matching policy
+  # targets). Passed via `kopia snapshot create --override-source=...` so the
+  # snapshot registers under the resolved source regardless of OS user, system
+  # hostname, or mount point.
+  snapshotTarget =
+    backup: snapshot:
+    "${resolveSourceUser backup snapshot}@${resolveSourceHost snapshot}:${resolveSourcePath snapshot}";
+}
diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
index 8d38a402766f..12c4726db3a2 100644
--- a/nixos/modules/services/backup/kopia/policy-service.nix
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -6,6 +6,7 @@
 }:
 let
   cfg = config.services.kopia;
+  helpers = import ./helpers.nix { inherit lib config; };
 in
 {
   options.services.kopia.backups = lib.mkOption {
@@ -53,13 +54,30 @@ in
     );
   };
 
-  config = lib.mkIf (cfg.backups != { }) {
+  config =
+    let
+      effectivePolicies =
+        backup:
+        let
+          snapshotPolicyEntries = lib.foldl' lib.mergeAttrs { } (
+            lib.mapAttrsToList (
+              _: snapshot:
+              lib.optionalAttrs (snapshot.policy != { }) {
+                ${helpers.snapshotTarget backup snapshot} = snapshot.policy;
+              }
+            ) backup.snapshots
+          );
+        in
+        lib.recursiveUpdate snapshotPolicyEntries backup.policies.entries;
+    in
+    lib.mkIf (cfg.backups != { }) {
     systemd.services = lib.mapAttrs' (
       name: backup:
       let
         kopiaExe = lib.getExe cfg.package;
+        policies = effectivePolicies backup;
         policyFile = pkgs.writeText "kopia-policy-${name}.json" (
-          builtins.toJSON backup.policies.entries
+          builtins.toJSON policies
         );
       in
       lib.nameValuePair "kopia-policy-${name}" {
@@ -91,6 +109,6 @@ in
             --from-file=${policyFile}
         '';
       }
-    ) (lib.filterAttrs (_: backup: backup.policies.entries != { }) cfg.backups);
+    ) (lib.filterAttrs (_: backup: effectivePolicies backup != { }) cfg.backups);
   };
 }
diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
index 6d6a2aa84e22..ede0405e5623 100644
--- a/nixos/modules/services/backup/kopia/snapshot-service.nix
+++ b/nixos/modules/services/backup/kopia/snapshot-service.nix
@@ -8,6 +8,7 @@
 let
   inherit (utils.systemdUtils.unitOptions) unitOption;
   cfg = config.services.kopia;
+  helpers = import ./helpers.nix { inherit lib config; };
 in
 {
   options.services.kopia.backups = lib.mkOption {
@@ -75,6 +76,24 @@ in
                   };
                 };
 
+                policy = lib.mkOption {
+                  type = lib.types.attrsOf lib.types.anything;
+                  default = { };
+                  description = ''
+                    Per-snapshot kopia policy. Merged into
+                    {option}`services.kopia.backups.<name>.policies.entries`
+                    under the target `''${user}@''${host}:''${path}`, with explicit
+                    entries from `policies.entries` taking precedence. Use
+                    `kopia policy export` to inspect the format.
+                  '';
+                  example = lib.literalExpression ''
+                    {
+                      retention.keepDaily = 7;
+                      compression.compressorName = "zstd";
+                    }
+                  '';
+                };
+
                 extraSnapshotArgs = lib.mkOption {
                   type = lib.types.listOf lib.types.str;
                   default = [ ];
@@ -202,12 +221,8 @@ in
         snapName: snapshot:
         let
           kopiaExe = lib.getExe cfg.package;
-          user = if snapshot.user != null then snapshot.user else backup.user;
-          sourceUser = if snapshot.source.user != null then snapshot.source.user else user;
-          sourceHost =
-            if snapshot.source.host != null then snapshot.source.host else config.networking.hostName;
-          sourcePath = if snapshot.source.path != null then snapshot.source.path else snapshot.path;
-          source = "${sourceUser}@${sourceHost}:${sourcePath}";
+          user = helpers.resolveOsUser backup snapshot;
+          source = helpers.snapshotTarget backup snapshot;
           extraArgs = lib.concatStringsSep " " (
             [ "--override-source=${lib.escapeShellArg source}" ]
             ++ map lib.escapeShellArg snapshot.extraSnapshotArgs
diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index 5f174430273a..411aaafaf6fb 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -248,6 +248,16 @@ in
           };
         };
 
+        # Test: per-snapshot policy sugar (auto-derived into policies.entries)
+        with-snapshot-policy = {
+          repository.filesystem.path = "/var/lib/kopia-repo-snapshot-policy";
+          inherit passwordFile;
+          snapshots.default = {
+            path = "/opt";
+            policy.retention.keepDaily = 11;
+          };
+        };
+
         # Test: custom web port
         with-web-custom-port = {
           repository.filesystem.path = "/var/lib/kopia-repo-web-custom";
@@ -424,6 +434,14 @@ in
             " | jq -e '.compression.compressorName == \"zstd\"'"
         )
 
+    with subtest("with-snapshot-policy: per-snapshot policy is auto-derived"):
+        machine.wait_for_unit("kopia-policy-with-snapshot-policy.service")
+        machine.succeed(
+            "${kopiaEnv "with-snapshot-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.retention.keepDaily == 11'"
+        )
+
     with subtest("with-web: web UI responds with 401"):
         machine.succeed("systemctl start kopia-repository-with-web.service")
         machine.succeed("systemctl start kopia-web-with-web.service")
