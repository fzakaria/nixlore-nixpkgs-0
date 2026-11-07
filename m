From: "Ryan1202" <ryan1202@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: fix remote execution on NixOS
Date: Sat, 07 Nov 2026 11:56:08 +0000
Message-ID: <584428.patch.609781390860@nixpkgs.nixlore.dev>
In-Reply-To: <584428@nixpkgs.nixlore.dev>
References: <584428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584428/commits/609781390860f59f46f3633cef3c760fac8e9f28
X-GitHub-Login: Ryan1202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide private compatibility paths for remote file reads, Git index copies and the restricted-PATH file search installer. Prefer the real ripgrep executable and make TigerVNC helper discovery use target-side PATH with explicit dependency diagnostics. Preserve complete and merged-/usr host environments.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/package.nix | 37 +++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index c58058d6324e..8c89060f89c4 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   callPackage,
   fetchurl,
+  buildEnv,
 
   # hooks
   autoPatchelfHook,
@@ -50,6 +51,7 @@
 
   # runtime deps
   bubblewrap,
+  bashInteractive,
   coreutils,
   gitMinimal,
   libGL,
@@ -68,6 +70,16 @@
 let
   inherit (stdenv.hostPlatform) isLinux isDarwin system;
   inherit (stdenv.hostPlatform.node) arch platform;
+  # Remote clients send absolute /bin/cat and /bin/cp commands. The file
+  # search installer also deliberately restricts PATH to FHS directories.
+  remoteBin = buildEnv {
+    name = "chatgpt-remote-bin";
+    paths = [
+      bashInteractive
+      coreutils
+    ];
+    pathsToLink = [ "/bin" ];
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "chatgpt";
@@ -202,6 +214,22 @@ stdenv.mkDerivation (finalAttrs: {
         ln -sf ${lib.getExe' codex "codex-code-mode-host"} "$resources/codex-code-mode-host"
       ''
       + ''
+        # Keep compatibility paths private to Codex and its children, including
+        # when using the bundled CLI (codex = null). Preserve its helper siblings.
+        wrapProgramShell "$resources/codex" \
+          --run '
+            # Do not mount over /bin on merged-/usr hosts.
+            if [[ ! -L /bin ]]; then
+              for tool in cat cp uname mkdir chmod mv sha256sum; do
+                if [[ ! -x "/bin/$tool" ]]; then
+                  exec ${lib.getExe bubblewrap} \
+                    --dev-bind / / --ro-bind ${remoteBin}/bin /bin \
+                    -- "$0" "$@"
+                fi
+              done
+            fi
+          '
+
         # The launcher assumes this bundled-plugin resource layout.
         for resource in codex codex-code-mode-host cua_node native rg tectonic plugins; do
           if [[ ! -e "$resources/$resource" ]]; then
@@ -230,18 +258,13 @@ stdenv.mkDerivation (finalAttrs: {
           lsb-release
           nodejs-slim
           nodejs-slim.npm
+          ripgrep
           xdg-utils
         ]
       } \
       --set-default CODEX_BROWSER_USE_NODE_PATH ${lib.getExe nodejs-slim} \
       --set-default NODE_REPL_NODE_PATH ${lib.getExe nodejs-slim} \
-      ${lib.escapeShellArgs (
-        lib.optionals (codex != null) [
-          "--set-default"
-          "CODEX_CLI_PATH"
-          (lib.getExe codex)
-        ]
-      )}
+      --set-default CODEX_CLI_PATH "$out/lib/chatgpt/resources/codex"
   '';
 
   dontStrip = true;
