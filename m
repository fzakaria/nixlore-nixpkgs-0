From: "Tatu Argillander" <tatu.argillander@kouralabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vtsls: add lsp initialization smoke test
Date: Wed, 01 Jul 2026 20:58:31 +0000
Message-ID: <537568.patch.0b0b9aa32d89@nixpkgs.nixlore.dev>
In-Reply-To: <537568@nixpkgs.nixlore.dev>
References: <537568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537568/commits/0b0b9aa32d89628c5ea741e92bbdb7909afb9711
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 389d1a8463a7efefed2a13a7f57678abb164c002)
---
 pkgs/by-name/vt/vtsls/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
index e5e6ad17db52..7fac88f81b36 100644
--- a/pkgs/by-name/vt/vtsls/package.nix
+++ b/pkgs/by-name/vt/vtsls/package.nix
@@ -9,6 +9,8 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   nix-update-script,
+  vtsls,
+  runCommand,
 }:
 let
   pnpm' = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
@@ -94,6 +96,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+
+    tests.smoke =
+      runCommand "vtsls-smoke-test"
+        {
+        }
+        ''
+          INIT_REQUEST='{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"processId":null,"rootUri":"file:///tmp","workspaceFolders":[{"uri":"file:///tmp","name":"test"}],"capabilities":{}}}'
+          CONTENT_LENGTH=''${#INIT_REQUEST}
+
+          RESPONSE=$(
+            {
+              printf "Content-Length: %d\r\n\r\n%s" "$CONTENT_LENGTH" "$INIT_REQUEST"
+              sleep 1
+            } | timeout 3  ${lib.getExe vtsls} --stdio 2>&1 | head -c 1000
+          ) || true
+
+          echo "$RESPONSE" | grep -q '"capabilities"'
+          touch $out
+        '';
   };
 
   meta = {
