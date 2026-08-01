From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildNpmPackage: pass npm flags correctly with structured attributes
Date: Sat, 01 Aug 2026 01:36:06 +0000
Message-ID: <547948.patch.9bbe8c493351@nixpkgs.nixlore.dev>
In-Reply-To: <547948@nixpkgs.nixlore.dev>
References: <547948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547948/commits/9bbe8c49335144bd3b13c7c6214c5f789e909ae0
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `__structuredAttrs = true` the flag attributes are Bash arrays, so
`$npmFlags` expanded to the first element only. Build the argument lists
with stdenv's `concatTo`, which handles both strings and arrays, and log
them with `echoCmd`.
---
 .../build-npm-package/hooks/npm-build-hook.sh     |  7 ++++++-
 .../build-npm-package/hooks/npm-config-hook.sh    | 15 +++++++++++++--
 .../build-npm-package/hooks/npm-install-hook.sh   | 14 ++++++++++++--
 3 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
index 0304dc88765a..955c16e3c228 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
@@ -14,7 +14,12 @@ npmBuildHook() {
         exit 1
     fi
 
-    if ! npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" $npmBuildFlags "${npmBuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    local flagsArray=()
+    concatTo flagsArray npmBuildFlags npmBuildFlagsArray npmFlags npmFlagsArray
+
+    echoCmd 'npmBuildHook flags' "${flagsArray[@]}"
+
+    if ! npm run ${npmWorkspace+--workspace=$npmWorkspace} "$npmBuildScript" "${flagsArray[@]}"; then
         echo
         echo "ERROR: \`npm run $npmBuildScript [...]\` failed"
         echo
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 0fa2e14a1e7f..b2534cf1bacd 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -12,6 +12,13 @@ npmConfigHook() {
     export forceGitDeps
     export prefetchNpmDeps="@prefetchNpmDeps@"
 
+    local nixNpmFlags=()
+    local nixNpmInstallFlags=()
+    local nixNpmRebuildFlags=()
+    concatTo nixNpmFlags npmFlags npmFlagsArray
+    concatTo nixNpmInstallFlags npmInstallFlags npmInstallFlagsArray
+    concatTo nixNpmRebuildFlags npmRebuildFlags npmRebuildFlagsArray
+
     if [ -n "${npmRoot-}" ]; then
       pushd "$npmRoot"
     fi
@@ -127,7 +134,9 @@ npmConfigHook() {
 
     echo "Installing dependencies"
 
-    if ! npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    echoCmd 'npmConfigHook ci flags' "${nixNpmInstallFlags[@]}" "${nixNpmFlags[@]}"
+
+    if ! npm ci --ignore-scripts "${nixNpmInstallFlags[@]}" "${nixNpmFlags[@]}"; then
         echo
         echo "ERROR: npm failed to install dependencies"
         echo
@@ -143,7 +152,9 @@ npmConfigHook() {
 
     patchShebangs node_modules
 
-    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+    echoCmd 'npmConfigHook rebuild flags' "${nixNpmRebuildFlags[@]}" "${nixNpmFlags[@]}"
+
+    npm rebuild "${nixNpmRebuildFlags[@]}" "${nixNpmFlags[@]}"
 
     patchShebangs node_modules
 
diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index d495caf2d048..52fc94a8dd25 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -7,12 +7,17 @@ npmInstallHook() {
 
     local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
 
+    local packFlagsArray=()
+    concatTo packFlagsArray npmPackFlags npmPackFlagsArray npmFlags npmFlagsArray
+
+    echoCmd 'npmInstallHook pack flags' "${packFlagsArray[@]}"
+
     # `npm pack` writes to cache so temporarily override it
     while IFS= read -r file; do
         local dest="$packageOut/$(dirname "$file")"
         mkdir -p "$dest"
         cp "${npmWorkspace-.}/$file" "$dest"
-    done < <(@jq@ --raw-output '.[0].files | map(.path | select(. | startswith("node_modules/") | not)) | join("\n")' <<< "$(npm_config_cache="$HOME/.npm" npm pack --json --dry-run --loglevel=warn --no-foreground-scripts ${npmWorkspace+--workspace=$npmWorkspace} $npmPackFlags "${npmPackFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}")")
+    done < <(@jq@ --raw-output '.[0].files | map(.path | select(. | startswith("node_modules/") | not)) | join("\n")' <<< "$(npm_config_cache="$HOME/.npm" npm pack --json --dry-run --loglevel=warn --no-foreground-scripts ${npmWorkspace+--workspace=$npmWorkspace} "${packFlagsArray[@]}")")
 
     nodejsInstallExecutables "${npmWorkspace-.}/package.json"
 
@@ -22,7 +27,12 @@ npmInstallHook() {
 
     if [ ! -d "$nodeModulesPath" ]; then
         if [ -z "${dontNpmPrune-}" ]; then
-            if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} $npmPruneFlags "${npmPruneFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+            local pruneFlagsArray=()
+            concatTo pruneFlagsArray npmPruneFlags npmPruneFlagsArray npmFlags npmFlagsArray
+
+            echoCmd 'npmInstallHook prune flags' "${pruneFlagsArray[@]}"
+
+            if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} "${pruneFlagsArray[@]}"; then
               echo
               echo
               echo "ERROR: npm prune step failed"
