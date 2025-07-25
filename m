From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/php: update composer parameters and variable expansion
Date: Fri, 25 Jul 2025 20:31:42 +0000
Message-ID: <428443.patch.55efdc126f2a@nixpkgs.nixlore.dev>
In-Reply-To: <428443@nixpkgs.nixlore.dev>
References: <428443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428443/commits/55efdc126f2a706df3ee048f52457537d6baf68c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php/builders/v2/hooks/composer-vendor-hook.sh | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
index 867ee1189b94..9fccc90d014a 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
@@ -5,9 +5,6 @@ source @phpScriptUtils@
 
 declare -g out
 declare -g composerLock
-declare -g composerNoDev="${composerNoDev:+--no-dev}"
-declare -g composerNoPlugins="${composerNoPlugins:+--no-plugins}"
-declare -g composerNoScripts="${composerNoScripts:+--no-scripts}"
 
 preConfigureHooks+=(composerVendorConfigureHook)
 preBuildHooks+=(composerVendorBuildHook)
@@ -35,9 +32,9 @@ composerVendorConfigureHook() {
       --no-interaction \
       --no-progress \
       --optimize-autoloader \
-      "${composerNoDev}" \
-      "${composerNoPlugins}" \
-      "${composerNoScripts}" \
+      ${composerNoDev:+--no-dev} \
+      ${composerNoPlugins:+--no-plugins} \
+      ${composerNoScripts:+--no-scripts} \
       update
 
     if [[ -f "composer.lock" ]]; then
@@ -79,9 +76,9 @@ composerVendorBuildHook() {
     --no-interaction \
     --no-progress \
     --optimize-autoloader \
-    "${composerNoDev}" \
-    "${composerNoPlugins}" \
-    "${composerNoScripts}" \
+    ${composerNoDev:+--no-dev} \
+    ${composerNoPlugins:+--no-plugins} \
+    ${composerNoScripts:+--no-scripts} \
     install
 
   echo "Finished composerVendorBuildHook"
