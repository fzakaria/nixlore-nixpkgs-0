From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pnpmBuildHook: quote the example output for clarification
Date: Sun, 09 Aug 2026 19:06:45 +0000
Message-ID: <550875.patch.f4716ca6b5bf@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875/commits/f4716ca6b5bfe84edadadbb0e0ff8b4927166782
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of arrays is so that things are handled properly if
there spaces and other things. This clarifies what the arguments
actually are and how they are segmented
---
 pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
index f1670d726633..df16063ea599 100644
--- a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
+++ b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
@@ -17,12 +17,16 @@ pnpmBuildHook() {
     local -a pnpmFlagsArray
     concatTo pnpmFlagsArray pnpmFlags
 
+    # You cannot combine bash formatting operators unfortunately.
+    local -r buildScript="${pnpmBuildScript:-build}"
+    local -r workspacesArray=("${pnpmWorkspacesArray[@]/#/--filter=}")
+
     echo
     echo "Running"
-    echo "pnpm ${pnpmFlagsArray[*]} run ${pnpmWorkspacesArray[*]/#/--filter=} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[*]}"
+    echo "pnpm ${pnpmFlagsArray[*]@Q} run ${workspacesArray[*]@Q} ${buildScript@Q} ${pnpmBuildFlagsArray[*]@Q}"
     echo
 
-    if ! pnpm "${pnpmFlagsArray[@]}" run "${pnpmWorkspacesArray[@]/#/--filter=}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then
+    if ! pnpm "${pnpmFlagsArray[@]}" run "${workspacesArray[@]}" "${buildScript}" "${pnpmBuildFlagsArray[@]}"; then
         echo
         echo "ERROR: 'pnpm run ${pnpmBuildScript:-build}' failed"
         echo
