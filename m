From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] nixos/tests/kopia: cover policies.declarative
Date: Fri, 27 Feb 2026 16:46:30 +0000
Message-ID: <494870.patch.7cc735d567f1@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/7cc735d567f1649d6deca9765d505b85cb29bcc8
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kopia.nix | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index bf452ac2e2e7..7422cdc9603c 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -248,6 +248,19 @@ in
           };
         };
 
+        # Test: declarative policy mode (--delete-other-policies)
+        with-declarative-policy = {
+          repository.filesystem.path = "/var/lib/kopia-repo-declarative-policy";
+          inherit passwordFile;
+          snapshots.default = {
+            path = "/opt";
+          };
+          policies = {
+            declarative = true;
+            entries."(global)".retention.keepDaily = 13;
+          };
+        };
+
         # Test: per-snapshot policy sugar (auto-derived into policies.entries)
         with-snapshot-policy = {
           repository.filesystem.path = "/var/lib/kopia-repo-snapshot-policy";
@@ -425,6 +438,32 @@ in
             " | jq -e '.compression.compressorName == \"zstd\"'"
         )
 
+    with subtest("with-declarative-policy: --delete-other-policies removes external entries"):
+        machine.wait_for_unit("kopia-policy-with-declarative-policy.service")
+        # Inject a per-path policy not declared by the module
+        machine.succeed(
+            "${kopiaEnv "with-declarative-policy"}"
+            " kopia policy set /srv --keep-daily=99"
+        )
+        machine.succeed(
+            "${kopiaEnv "with-declarative-policy"}"
+            " kopia policy export"
+            " | jq -e 'has(\"root@machine:/srv\")'"
+        )
+        # Re-run policy import; declarative mode should drop the extra entry
+        machine.succeed("systemctl restart kopia-policy-with-declarative-policy.service")
+        machine.succeed(
+            "${kopiaEnv "with-declarative-policy"}"
+            " kopia policy export"
+            " | jq -e 'has(\"root@machine:/srv\") | not'"
+        )
+        # The module's (global) policy survived
+        machine.succeed(
+            "${kopiaEnv "with-declarative-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.retention.keepDaily == 13'"
+        )
+
     with subtest("with-snapshot-policy: per-snapshot policy is auto-derived"):
         machine.wait_for_unit("kopia-policy-with-snapshot-policy.service")
         machine.succeed(
