From: "mood" <mood.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] nixos/kopia: apply declarative policies without entries
Date: Fri, 27 Feb 2026 16:46:41 +0000
Message-ID: <494870.patch.d27350a7f7b1@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/d27350a7f7b1427c747c6d6bc9c9d26fb0d1c185
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/backup/kopia/policy-service.nix  |  2 +-
 nixos/tests/kopia.nix                         | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
index aede1eb485be..92e8a2b29d7b 100644
--- a/nixos/modules/services/backup/kopia/policy-service.nix
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -139,6 +139,6 @@ in
               --from-file=${policyFile}
           '';
         }
-      ) (lib.filterAttrs (_: backup: effectivePolicies backup != { }) cfg.backups);
+      ) (lib.filterAttrs (_: backup: effectivePolicies backup != { } || backup.policies.declarative) cfg.backups);
     };
 }
diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index 878ef701a9dc..dad34882d461 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -270,6 +270,17 @@ in
           };
         };
 
+        # Test: declarative policy mode without any declared entries still
+        # deletes externally-created policies.
+        with-empty-declarative-policy = {
+          repository.filesystem.path = "/var/lib/kopia-repo-empty-declarative-policy";
+          inherit passwordFile;
+          snapshots.default = {
+            path = "/opt";
+          };
+          policies.declarative = true;
+        };
+
         # Test: per-snapshot policy sugar (auto-derived into policies.entries)
         with-snapshot-policy = {
           repository.filesystem.path = "/var/lib/kopia-repo-snapshot-policy";
@@ -485,6 +496,24 @@ in
             " | jq -e '.retention.keepDaily == 13'"
         )
 
+    with subtest("with-empty-declarative-policy: deletes external entries without declared ones"):
+        machine.wait_for_unit("kopia-policy-with-empty-declarative-policy.service")
+        machine.succeed(
+            "${kopiaEnv "with-empty-declarative-policy"}"
+            " kopia policy set /srv --keep-daily=99"
+        )
+        machine.succeed(
+            "${kopiaEnv "with-empty-declarative-policy"}"
+            " kopia policy export"
+            " | jq -e 'has(\"root@machine:/srv\")'"
+        )
+        machine.succeed("systemctl restart kopia-policy-with-empty-declarative-policy.service")
+        machine.succeed(
+            "${kopiaEnv "with-empty-declarative-policy"}"
+            " kopia policy export"
+            " | jq -e 'has(\"root@machine:/srv\") | not'"
+        )
+
     with subtest("with-snapshot-policy: per-snapshot policy is auto-derived"):
         machine.wait_for_unit("kopia-policy-with-snapshot-policy.service")
         machine.succeed(
