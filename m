From: "Claude Code" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDubPackage: fix flag arrays not being expanded correctly
Date: Wed, 04 Feb 2026 18:34:48 +0000
Message-ID: <487006.patch.55c6ea0adede@nixpkgs.nixlore.dev>
In-Reply-To: <487006@nixpkgs.nixlore.dev>
References: <487006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487006/commits/55c6ea0adede79ef4aac5bea05328af50c60f1e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use concatTo to properly handle dubBuildFlags, dubTestFlags, and
dubFlags. Previously these were used as "${var[@]}" but Nix lists
become space-separated strings, not bash arrays, causing all flags
to be concatenated into a single argument.

Co-Authored-By: Claude Opus 4.5 <noreply@anthropic.com>
(cherry picked from commit 5d14a3f126070396a3b750bd495aace3472861bd)
---
 .../dlang/builddubpackage/hooks/dub-build-hook.sh        | 9 ++++++++-
 .../dlang/builddubpackage/hooks/dub-check-hook.sh        | 8 +++++++-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh b/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
index 400d7bcfc632..78a7e75deaa6 100644
--- a/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
+++ b/pkgs/build-support/dlang/builddubpackage/hooks/dub-build-hook.sh
@@ -2,7 +2,14 @@ dubBuildHook() {
     runHook preBuild
     echo "Executing dubBuildHook"
 
-    dub build --skip-registry=all --build="${dubBuildType-"release"}" "${dubBuildFlags[@]}" "${dubFlags[@]}"
+    local flagsArray=(
+        --skip-registry=all
+        "--build=${dubBuildType-release}"
+    )
+    concatTo flagsArray dubBuildFlags dubFlags
+
+    echoCmd 'dubBuildHook flags' "${flagsArray[@]}"
+    dub build "${flagsArray[@]}"
 
     echo "Finished dubBuildHook"
     runHook postBuild
diff --git a/pkgs/build-support/dlang/builddubpackage/hooks/dub-check-hook.sh b/pkgs/build-support/dlang/builddubpackage/hooks/dub-check-hook.sh
index 99ffd4ae1cb9..de6d7c0f7c32 100644
--- a/pkgs/build-support/dlang/builddubpackage/hooks/dub-check-hook.sh
+++ b/pkgs/build-support/dlang/builddubpackage/hooks/dub-check-hook.sh
@@ -2,7 +2,13 @@ dubCheckHook() {
     runHook preCheck
     echo "Executing dubCheckHook"
 
-    dub test --skip-registry=all "${dubTestFlags[@]}" "${dubFlags[@]}"
+    local flagsArray=(
+        --skip-registry=all
+    )
+    concatTo flagsArray dubTestFlags dubFlags
+
+    echoCmd 'dubCheckHook flags' "${flagsArray[@]}"
+    dub test "${flagsArray[@]}"
 
     echo "Finished dubCheckHook"
     runHook postCheck
