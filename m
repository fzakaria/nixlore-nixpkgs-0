From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] importNpmLock: pass npm flags correctly with structured attributes
Date: Sat, 01 Aug 2026 01:36:07 +0000
Message-ID: <547948.patch.6621540d4090@nixpkgs.nixlore.dev>
In-Reply-To: <547948@nixpkgs.nixlore.dev>
References: <547948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547948/commits/6621540d40905a59afd0a240c7a1fef82472d02f
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same `$npmFlags` expansion bug as in buildNpmPackage's hooks, fixed the
same way. `importNpmLock.buildNodeModules` enables `__structuredAttrs`
by default, so its callers are affected without opting in.
---
 .../node/import-npm-lock/hooks/npm-config-hook.sh  | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
index 35c3a2061d4b..50579516299c 100644
--- a/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/import-npm-lock/hooks/npm-config-hook.sh
@@ -34,7 +34,12 @@ npmConfigHook() {
 
     echo "Installing dependencies"
 
-    if ! npm install --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    local flagsArray=()
+    concatTo flagsArray npmInstallFlags npmInstallFlagsArray npmFlags npmFlagsArray
+
+    echoCmd 'npmConfigHook install flags' "${flagsArray[@]}"
+
+    if ! npm install --ignore-scripts "${flagsArray[@]}"; then
         echo
         echo "ERROR: npm failed to install dependencies"
         echo
@@ -47,7 +52,12 @@ npmConfigHook() {
 
     patchShebangs node_modules
 
-    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+    flagsArray=()
+    concatTo flagsArray npmRebuildFlags npmRebuildFlagsArray npmFlags npmFlagsArray
+
+    echoCmd 'npmConfigHook rebuild flags' "${flagsArray[@]}"
+
+    npm rebuild "${flagsArray[@]}"
 
     patchShebangs node_modules
 
