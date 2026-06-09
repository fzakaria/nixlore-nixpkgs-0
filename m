From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] npmHooks.npmInstallHook: Allow use outside isntallPhase
Date: Tue, 09 Jun 2026 19:56:16 +0000
Message-ID: <530060.patch.237781245c1d@nixpkgs.nixlore.dev>
In-Reply-To: <530060@nixpkgs.nixlore.dev>
References: <530060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530060/commits/237781245c1db72caf2e8c502112a2269f37a5d0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it would infreq if used in {pre, post}Install
---
 .../build-npm-package/hooks/npm-install-hook.sh   | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
index d495caf2d048..40e6f1fcc26d 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
@@ -1,10 +1,9 @@
 # shellcheck shell=bash
 
-npmInstallHook() {
+# For use outside installPhase
+npmInstallPhase() {
     echo "Executing npmInstallHook"
 
-    runHook preInstall
-
     local -r packageOut="$out/lib/node_modules/$(@jq@ --raw-output '.name' package.json)"
 
     # `npm pack` writes to cache so temporarily override it
@@ -39,11 +38,17 @@ npmInstallHook() {
         cp -r node_modules "$nodeModulesPath"
     fi
 
-    runHook postInstall
-
     echo "Finished npmInstallHook"
 }
 
+npmInstallHook() {
+    runHook preInstall
+
+    npmInstallPhase
+
+    runHook postInstall
+}
+
 if [ -z "${dontNpmInstall-}" ] && [ -z "${installPhase-}" ]; then
     installPhase=npmInstallHook
 fi
