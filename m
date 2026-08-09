From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pnpmBuildHook: Put the pnpmFlags to pnpm, not the build script
Date: Sun, 09 Aug 2026 19:06:44 +0000
Message-ID: <550875.patch.2d7af4a6b57f@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875/commits/2d7af4a6b57f96e640f2237cb5b87e84ffb94aaa
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a bug TBH, the flags should be to pnpm, not the script
---
 pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
index 69f5fa4ed2ef..f1670d726633 100644
--- a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
+++ b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
@@ -12,15 +12,17 @@ pnpmBuildHook() {
     concatTo pnpmWorkspacesArray pnpmWorkspaces
 
     local -a pnpmBuildFlagsArray
-    concatTo pnpmBuildFlagsArray pnpmFlags pnpmBuildFlags
+    concatTo pnpmBuildFlagsArray pnpmBuildFlags
 
+    local -a pnpmFlagsArray
+    concatTo pnpmFlagsArray pnpmFlags
 
     echo
     echo "Running"
-    echo "pnpm run ${pnpmWorkspacesArray[*]/#/--filter=} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[*]}"
+    echo "pnpm ${pnpmFlagsArray[*]} run ${pnpmWorkspacesArray[*]/#/--filter=} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[*]}"
     echo
 
-    if ! pnpm run "${pnpmWorkspacesArray[@]/#/--filter=}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then
+    if ! pnpm "${pnpmFlagsArray[@]}" run "${pnpmWorkspacesArray[@]/#/--filter=}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then
         echo
         echo "ERROR: 'pnpm run ${pnpmBuildScript:-build}' failed"
         echo
