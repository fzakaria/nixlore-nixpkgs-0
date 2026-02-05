From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] npmHooks.npmConfigHook: Improve structuredAttrs support
Date: Thu, 05 Feb 2026 01:27:27 +0000
Message-ID: <487096.patch.810fb874d7ed@nixpkgs.nixlore.dev>
In-Reply-To: <487096@nixpkgs.nixlore.dev>
References: <487096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487096/commits/810fb874d7ed961df452cb057e127baaaf935924
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So npmInstallFlags can be structured
---
 .../node/build-npm-package/hooks/npm-config-hook.sh    | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 3e7fcbd69133..b3b1ec503a72 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -122,7 +122,10 @@ npmConfigHook() {
 
     echo "Installing dependencies"
 
-    if ! npm ci --ignore-scripts $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
+    local -a ciFlagsArray
+    concatTo ciFlagsArray npmInstallFlags npmInstallFlagsArray npmFlags npmFlagsArray
+
+    if ! npm ci --ignore-scripts "${ciFlagsArray[@]}"; then
         echo
         echo "ERROR: npm failed to install dependencies"
         echo
@@ -138,7 +141,10 @@ npmConfigHook() {
 
     patchShebangs node_modules
 
-    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
+    local -a rebuildFlagsArray
+    concatTo rebuildFlagsArray npmRebuildFlagsArray npmFlags npmCiFlagsArray
+
+    npm rebuild "${rebuildFlagsArray[@]}"
 
     patchShebangs node_modules
 
