From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: isolate launcher utilities from application PATH
Date: Tue, 13 Oct 2026 16:11:51 +0000
Message-ID: <573644.patch.35a5d34b9aa0@nixpkgs.nixlore.dev>
In-Reply-To: <573644@nixpkgs.nixlore.dev>
References: <573644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573644/commits/35a5d34b9aa05119dcda46d2444640d5c7a8aaff
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use absolute paths for cache preparation and locking. Keep Coreutils as an application PATH fallback instead of overriding caller commands in both wrappers.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/launcher.nix | 30 ++++++++++++----------------
 pkgs/by-name/ch/chatgpt/package.nix  |  2 +-
 2 files changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
index 403b9b45e3bc..53572ef5f76a 100644
--- a/pkgs/by-name/ch/chatgpt/launcher.nix
+++ b/pkgs/by-name/ch/chatgpt/launcher.nix
@@ -1,5 +1,6 @@
 # Electron rewrites bundled plugin manifests, so they need a writable copy.
 {
+  lib,
   coreutils,
   flock,
   writeShellApplication,
@@ -8,11 +9,6 @@
 writeShellApplication {
   name = "chatgpt-launcher";
 
-  runtimeInputs = [
-    coreutils
-    flock
-  ];
-
   text = ''
     : "''${CHATGPT_EXECUTABLE:?}"
     : "''${CHATGPT_RESOURCES_SOURCE:?}"
@@ -22,15 +18,15 @@ writeShellApplication {
     cacheRoot="$cacheHome/chatgpt/bundled-plugins-v2"
     resourcesPath="$cacheRoot/$CHATGPT_RESOURCES_CACHE_KEY"
 
-    mkdir -p "$cacheRoot"
+    ${lib.getExe' coreutils "mkdir"} -p "$cacheRoot"
     exec {initLockFd}> "$cacheRoot.lock"
-    flock --exclusive "$initLockFd"
+    ${lib.getExe flock} --exclusive "$initLockFd"
 
     # tmpfiles may remove the directory before its lock is acquired.
     while true; do
-      mkdir -p "$resourcesPath"
+      ${lib.getExe' coreutils "mkdir"} -p "$resourcesPath"
       if exec {resourcesLockFd}< "$resourcesPath"; then
-        flock --shared "$resourcesLockFd"
+        ${lib.getExe flock} --shared "$resourcesLockFd"
         [[ "$resourcesPath" -ef "/proc/self/fd/$resourcesLockFd" ]] && break
         exec {resourcesLockFd}>&-
       else
@@ -39,15 +35,15 @@ writeShellApplication {
     done
 
     if [[ ! -f "$resourcesPath/.complete" ]]; then
-      ln -sfn -t "$resourcesPath" \
+      ${lib.getExe' coreutils "ln"} -sfn -t "$resourcesPath" \
         "$CHATGPT_RESOURCES_SOURCE"/{codex,codex-code-mode-host,cua_node,native,rg,tectonic}
-      mkdir -p "$resourcesPath/plugins"
-      chmod -R u+w "$resourcesPath/plugins"
-      cp -RT --preserve=mode "$CHATGPT_RESOURCES_SOURCE/plugins" "$resourcesPath/plugins"
-      chmod -R u+w "$resourcesPath/plugins"
-      sync --file-system "$resourcesPath"
-      touch "$resourcesPath/.complete"
-      sync --file-system "$resourcesPath"
+      ${lib.getExe' coreutils "mkdir"} -p "$resourcesPath/plugins"
+      ${lib.getExe' coreutils "chmod"} -R u+w "$resourcesPath/plugins"
+      ${lib.getExe' coreutils "cp"} -RT --preserve=mode "$CHATGPT_RESOURCES_SOURCE/plugins" "$resourcesPath/plugins"
+      ${lib.getExe' coreutils "chmod"} -R u+w "$resourcesPath/plugins"
+      ${lib.getExe' coreutils "sync"} --file-system "$resourcesPath"
+      ${lib.getExe' coreutils "touch"} "$resourcesPath/.complete"
+      ${lib.getExe' coreutils "sync"} --file-system "$resourcesPath"
     fi
     exec {initLockFd}>&-
 
diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index adb41649dc17..8f463c00e434 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -223,7 +223,6 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath [
           bubblewrap
-          coreutils
           gitMinimal
           lsb-release
           nodejs-slim
@@ -231,6 +230,7 @@ stdenv.mkDerivation (finalAttrs: {
           xdg-utils
         ]
       } \
+      --suffix PATH : ${lib.makeBinPath [ coreutils ]} \
       --set-default CODEX_BROWSER_USE_NODE_PATH ${lib.getExe nodejs-slim} \
       --set-default NODE_REPL_NODE_PATH ${lib.getExe nodejs-slim} \
       ${lib.escapeShellArgs (
