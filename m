From: "Tom Pansino" <2768420+tpansino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex-acp: add RPC smoke test
Date: Tue, 03 Nov 2026 18:50:51 +0000
Message-ID: <582790.patch.e7830263da23@nixpkgs.nixlore.dev>
In-Reply-To: <582790@nixpkgs.nixlore.dev>
References: <582790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582790/commits/e7830263da23f1e01cc7ee812f4b5e9c9ee0649f
X-GitHub-Login: tpansino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Adam C. Stephens <adam@valkor.net>
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/co/codex-acp/package.nix | 40 +++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
index 63f9f4aca470..d6b40e2577d4 100644
--- a/pkgs/by-name/co/codex-acp/package.nix
+++ b/pkgs/by-name/co/codex-acp/package.nix
@@ -3,10 +3,13 @@
   buildNpmPackage,
   codex,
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
@@ -51,8 +54,41 @@ buildNpmPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--use-github-releases" ];
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--use-github-releases" ];
+    };
+    tests.e2e =
+      runCommand "check-codex-acp"
+        {
+          nativeBuildInputs = [
+            jq
+            writableTmpDirAsHomeHook
+          ];
+        }
+        ''
+          coproc ACP { timeout 30s ${lib.getExe finalAttrs.finalPackage}; }
+          acpPid=$ACP_PID
+          acpInput=''${ACP[1]}
+
+          printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":1,"clientCapabilities":{}}}' >&"$acpInput"
+          while IFS= read -r line; do
+            printf '%s\n' "$line" >> "$out"
+            if jq --exit-status '.id == 1' <<< "$line" > /dev/null; then
+              break
+            fi
+          done <&"''${ACP[0]}"
+          exec {acpInput}>&-
+          wait "$acpPid"
+
+          jq --exit-status --slurp '
+            any(.[];
+              .id == 1 and
+              .result.protocolVersion == 1 and
+              .result.agentInfo.name == "@agentclientprotocol/codex-acp"
+            )
+          ' "$out"
+        '';
   };
 
   meta = {
