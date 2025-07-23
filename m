From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaq: init passthru.tests
Date: Wed, 23 Jul 2025 23:01:59 +0000
Message-ID: <427899.patch.5051bfc798bc@nixpkgs.nixlore.dev>
In-Reply-To: <427899@nixpkgs.nixlore.dev>
References: <427899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427899/commits/5051bfc798bcd70df900aceb38f0aceca12a375f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ja/jaq/package.nix | 40 ++++++++++++++++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index 1f3561a7c286..7b4e5bbc271b 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  runCommand,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,7 +26,44 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.simple =
+      runCommand "jaq-test"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          set -o pipefail
+
+          # checking if 1 + 2 == 3.
+          if [[ "$(echo '{"a": 1, "b": 2}' | jaq 'add')" -eq 3 ]]; then
+            echo "test 1 passed"
+          else
+            echo "test 1 failed"
+            exit 1
+          fi
+
+          # echo out 0-3, map over them multiplying by 2, keep all elements under 5, add the results up together. Should be 6
+          if [[ "$(echo '[0, 1, 2, 3]' | jaq 'map(.*2) | [.[] | select(. < 5)] | add')" -eq 6 ]]; then
+            echo "test 2 passed"
+          else
+            echo "test 2 failed"
+            exit 1
+          fi
+
+          # fail on malformed input
+          if ! echo "0, 1, 4, " | jaq &>/dev/null; then
+            echo "test 3 passed"
+          else
+            echo "test 3 failed"
+            exit 1
+          fi
+
+          echo "All tests passed!"
+          touch $out
+        '';
+  };
 
   meta = {
     description = "Jq clone focused on correctness, speed and simplicity";
