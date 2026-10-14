From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/82] swiftPackages.swift: improve rpaths hook compatibility with Swift Build
Date: Wed, 14 Oct 2026 12:57:30 +0000
Message-ID: <574002.patch.1030af91b92a@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/1030af91b92a4099a0f3babd1db72bebece2c93d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift Build adds several rpaths to non-existent paths that add unwanted
packages to the closure unless they are fixed or removed.
---
 .../swift/by-name/sw/swift/package.nix        |  1 +
 .../swift/by-name/sw/swift/setup-hook.sh      | 58 +++++++++++++++----
 2 files changed, 49 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 08b8be98d361..283dfc34d5fb 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -193,6 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail @objdump@ ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llvm-objdump")} \
         --replace-fail @install_name_tool@ ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.llvm "llvm-install-name-tool")} \
         --replace-fail @stdlibPath@ ${lib.escapeShellArg stdlib.out} \
+        --replace-fail @store-dir@ ${lib.escapeShellArg builtins.storeDir} \
         --replace-fail @swiftPath@ "$out" \
         --replace-fail @swiftPlatform@ ${stdenv.hostPlatform.swift.platform}
     ''}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swift/setup-hook.sh
index 1d82805dab7b..671964bbe719 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/setup-hook.sh
@@ -1,27 +1,65 @@
 fixSwiftRpathsIn() {
     local dir=$1
 
-    local swiftPath=@swiftPath@/lib
-    local swiftPathForPlatform=@swiftPath@/lib/swift/@swiftPlatform@
+    echo "fixing stdlib rpaths in $dir"
+
+    local -a swiftPaths=(
+      @swiftPath@/lib/swift/@swiftPlatform@
+      @swiftPath@/usr/lib/swift/@swiftPlatform@
+      @swiftPath@/lib
+      @swiftPath@/usr/lib
+    )
     local stdlibPath=@stdlibPath@/lib
 
     local f
     while IFS= read -d "" f; do
         if LC_ALL=C isMachO "$f"; then
+            local -a rpaths
             IFS= readarray -d $'\n' -t rpaths < <(@objdump@ --macho --rpaths "$f" | tail -n +2)
+
+            local oldPath
+            local swiftPath
             for oldPath in "${rpaths[@]}"; do
-                local newPath=${oldPath/$swiftPathForPlatform/$stdlibPath}
-                newPath=${newPath/$swiftPath/$stdlibPath}
-                if [ "$newPath" != "$oldPath" ]; then
+                local newPath=$oldPath
+                for swiftPath in "${swiftPaths[@]}"; do
+                    newPath=${newPath/$swiftPath/$stdlibPath}
+                done
+
+                # Avoid depending on the SDK because this hook needs to work on Darwin and non-Darwin platforms.
+                # Swift Build 6.4 adds an rpath to the SDK, but we don’t have any backdeploy libraries there,
+                # so remove it to avoid pulling the SDK into any closure that needs to support backdeploying.
+                if [[ "$oldPath" =~ ^@store-dir@/[^-]*-apple-sdk-[0-9]+\.[0-9]+/Toolchains/XcodeDefault\.xctoolchain/usr/lib/swift[^/]*/macosx$ ]]; then
+                    echo "deleting SDK rpath $oldPath"
+                    @install_name_tool@ "$f" -delete_rpath "$oldPath"
+                elif [ "$newPath" != "$oldPath" ]; then
+                    echo "$f: replacing toolchain rpath $oldPath with stdlib rpath $newPath"
                     @install_name_tool@ "$f" -rpath "$oldPath" "$newPath"
                 fi
             done
         elif isELF "$f"; then
-            local oldRpaths=$(@patchelf@ --print-rpath "$f")
-            local newRpaths=${oldRpaths/$swiftPathForPlatform/$stdlibPath}
-            newRpaths=${newRpaths/$swiftPath/$stdlibPath}
-            if [ "$newRpaths" != "$oldRpaths" ]; then
-                @patchelf@ --set-rpath "$newRpaths" "$f"
+            local -a rpaths
+            IFS= readarray -d ':' -t rpaths < <(patchelf --print-rpath "$f" | tr -d $'\n')
+
+            # newRpaths will be built up as each rpath is examined because patchelf can’t patch only one at a time.
+            local -a newRpaths=()
+
+            local oldPath
+            local swiftPath
+            for oldPath in "${rpaths[@]}"; do
+                local newPath=$oldPath
+                for swiftPath in "${swiftPaths[@]}"; do
+                    newPath=${newPath/$swiftPath/$stdlibPath}
+                done
+                if [ "$newPath" != "$oldPath" ]; then
+                    echo "$f: replacing toolchain rpath $oldPath with stdlib rpath $newPath"
+                    newRpaths+=("$newPath")
+                else
+                    newRpaths+=("$oldPath")
+                fi
+            done
+
+            if [[ "${newRpaths[@]}" != "${rpaths[@]}" ]]; then
+                @patchelf@ --set-rpath "$(IFS=:; echo "${newRpaths[*]}")" "$f"
             fi
         fi
     done < <(find "$dir" -type f -print0)
