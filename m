From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] nixos/kopia/policy: assert per-snapshot policy targets don't collide
Date: Fri, 27 Feb 2026 16:46:35 +0000
Message-ID: <494870.patch.2d72a1b66a72@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/2d72a1b66a725a60765789733073efe4d36f6220
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/backup/kopia/policy-service.nix  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
index 492d5816c56c..bd762d51a131 100644
--- a/nixos/modules/services/backup/kopia/policy-service.nix
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -69,8 +69,39 @@ in
           );
         in
         lib.recursiveUpdate snapshotPolicyEntries backup.policies.entries;
+
+      # Snapshots whose `policy` field would collide in `policies.entries`
+      # because they resolve to the same `user@host:/path` source identifier.
+      # `lib.mergeAttrs` is shallow right-biased, so a collision would silently
+      # drop the earlier snapshot's policy; assert instead.
+      duplicatePolicyTargets =
+        backup:
+        let
+          policied = lib.filterAttrs (_: s: s.policy != { }) backup.snapshots;
+          entries = lib.mapAttrsToList (snapName: snapshot: {
+            inherit snapName;
+            target = helpers.snapshotTarget backup snapshot;
+          }) policied;
+        in
+        lib.filterAttrs (_: es: lib.length es > 1) (lib.groupBy (e: e.target) entries);
     in
     lib.mkIf (cfg.backups != { }) {
+      assertions = lib.concatLists (
+        lib.mapAttrsToList (
+          backupName: backup:
+          lib.mapAttrsToList (target: entries: {
+            assertion = false;
+            message =
+              "services.kopia.backups.${backupName}: snapshots "
+              + lib.concatMapStringsSep ", " (e: ''"${e.snapName}"'') entries
+              + " all resolve to the kopia source identifier `${target}`; "
+              + "their `policy` attributes would silently overwrite each "
+              + "other in `policies.entries`. Distinguish them via "
+              + "`source.{user,host,path}` overrides.";
+          }) (duplicatePolicyTargets backup)
+        ) cfg.backups
+      );
+
       systemd.services = lib.mapAttrs' (
         name: backup:
         let
