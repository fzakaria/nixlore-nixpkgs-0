From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] npmHooks.npmBuildHook: Allow to be used outside `buildPhase`
Date: Tue, 09 Jun 2026 19:56:15 +0000
Message-ID: <530060.patch.91cf57ca8422@nixpkgs.nixlore.dev>
In-Reply-To: <530060@nixpkgs.nixlore.dev>
References: <530060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530060/commits/91cf57ca8422be90c039aaf039e30ca5b2767eb4
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously it could be disabled, but not called outside. It
would just infreq if used in {pre, post}Build
---
 .../build-npm-package/hooks/npm-build-hook.sh   | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
index 0304dc88765a..a989db1d978d 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
@@ -1,10 +1,9 @@
 # shellcheck shell=bash
 
-npmBuildHook() {
+# For running npm build in a multi-language environment
+npmBuildPhase() {
     echo "Executing npmBuildHook"
 
-    runHook preBuild
-
     if [ -z "${npmBuildScript-}" ]; then
         echo
         echo "ERROR: no build script was specified"
@@ -28,9 +27,17 @@ npmBuildHook() {
         exit 1
     fi
 
-    runHook postBuild
-
     echo "Finished npmBuildHook"
+
+}
+
+# Hook for building automatically
+npmBuildHook() {
+    runHook preBuild
+
+    npmBuildPhase
+
+    runHook postBuild
 }
 
 if [ -z "${dontNpmBuild-}" ] && [ -z "${buildPhase-}" ]; then
