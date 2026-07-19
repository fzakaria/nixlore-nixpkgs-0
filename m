From: "k" <kashinathks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tokentopper: apply canonical formatting
Date: Sun, 19 Jul 2026 06:41:05 +0000
Message-ID: <543426.patch.20e4f0aa992b@nixpkgs.nixlore.dev>
In-Reply-To: <543426@nixpkgs.nixlore.dev>
References: <543426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543426/commits/20e4f0aa992befa434ec186d63e9fe03855c5498
X-GitHub-Login: Juskashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/to/tokentopper/package.nix | 41 +++++++++++++------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/to/tokentopper/package.nix b/pkgs/by-name/to/tokentopper/package.nix
index 519c35e2136f..15ed5c9b8c94 100644
--- a/pkgs/by-name/to/tokentopper/package.nix
+++ b/pkgs/by-name/to/tokentopper/package.nix
@@ -34,25 +34,28 @@ buildNpmPackage (finalAttrs: {
   passthru = {
     updateScript = nix-update-script { };
 
-    tests.smoke = runCommand "tokentopper-smoke-test" {
-      nativeBuildInputs = [
-        finalAttrs.finalPackage
-        jq
-      ];
-    } ''
-      export HOME="$(mktemp -d)"
-      mkdir -p "$HOME/.claude/projects/nix-smoke"
-      printf '%s\n' '{"type":"assistant","timestamp":"2026-07-01T10:00:00.000Z","sessionId":"nix-smoke","message":{"id":"nix-smoke-message","model":"claude-sonnet-4","usage":{"input_tokens":100,"output_tokens":25}}}' \
-        > "$HOME/.claude/projects/nix-smoke/session.jsonl"
-      tokentopper json > report.json
-      jq -e '
-        .schema == "tokentopper-summary/1" and
-        .tool.name == "tokentopper" and
-        .tool.version == "${finalAttrs.version}" and
-        (has("machine") | not)
-      ' report.json
-      touch "$out"
-    '';
+    tests.smoke =
+      runCommand "tokentopper-smoke-test"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            jq
+          ];
+        }
+        ''
+          export HOME="$(mktemp -d)"
+          mkdir -p "$HOME/.claude/projects/nix-smoke"
+          printf '%s\n' '{"type":"assistant","timestamp":"2026-07-01T10:00:00.000Z","sessionId":"nix-smoke","message":{"id":"nix-smoke-message","model":"claude-sonnet-4","usage":{"input_tokens":100,"output_tokens":25}}}' \
+            > "$HOME/.claude/projects/nix-smoke/session.jsonl"
+          tokentopper json > report.json
+          jq -e '
+            .schema == "tokentopper-summary/1" and
+            .tool.name == "tokentopper" and
+            .tool.version == "${finalAttrs.version}" and
+            (has("machine") | not)
+          ' report.json
+          touch "$out"
+        '';
   };
 
   meta = {
