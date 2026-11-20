From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex-acp: add simple rpc test
Date: Fri, 20 Nov 2026 03:55:46 +0000
Message-ID: <590727.patch.3588aaaba71a@nixpkgs.nixlore.dev>
In-Reply-To: <590727@nixpkgs.nixlore.dev>
References: <590727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590727/commits/3588aaaba71a3f854a596b73937f6e2d3825269e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-acp/package.nix | 32 ++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index 8a30b85b8dd7..f9dd9f447eb9 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -2,11 +2,15 @@
   lib,
   buildNpmPackage,
   codex,
+  codex-acp,
   fetchFromGitHub,
+  jq,
   makeBinaryWrapper,
   nix-update-script,
+  runCommand,
   stdenv,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -56,7 +60,33 @@ buildNpmPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.e2e =
+      runCommand "check-codex-acp"
+        {
+          nativeBuildInputs = [
+            jq
+            writableTmpDirAsHomeHook
+          ];
+        }
+        ''
+          set -o pipefail
+
+          {
+            printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":1,"clientCapabilities":{}}}'
+            sleep 3
+          } | timeout 10s ${lib.getExe codex-acp} > $out
+
+          jq --exit-status --slurp '
+            any(.[];
+              .id == 1 and
+              .result.protocolVersion == 1 and
+              .result.agentInfo.name == "@agentclientprotocol/codex-acp"
+            )
+          ' "$out"
+        '';
+  };
 
   meta = {
     description = "ACP adapter for Codex CLI";
