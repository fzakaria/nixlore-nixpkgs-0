From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] swiftPackages_ng.swiftpmHook: init at 6.2.4
Date: Sun, 30 Aug 2026 03:43:07 +0000
Message-ID: <557896.patch.e2408a353251@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/e2408a353251f34358012934fce618762c37e300
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hook is similar to the SwiftPM 5.10.1 hook already in Nixpkgs
except it also includes an install phase.
---
 .../by-name/sw/swiftpmHook/package.nix        |  43 +++++
 .../by-name/sw/swiftpmHook/setup-hook.sh      | 169 ++++++++++++++++++
 2 files changed, 212 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/setup-hook.sh

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/package.nix
new file mode 100644
index 000000000000..8b3a253e4308
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  cctools,
+  jq,
+  llvmPackages_upstream,
+  llvm_libtool,
+  makeSetupHook,
+  stdenv,
+  stdenvNoCC,
+  swiftpm,
+  swiftpmUnpackHook,
+}:
+
+let
+  vtool = stdenvNoCC.mkDerivation {
+    pname = "cctools-vtool";
+    version = lib.getVersion cctools;
+
+    buildCommand = ''
+      mkdir -p "$out/bin"
+      ln -s ${lib.getExe' cctools "vtool"} "$out/bin/vtool"
+    '';
+  };
+in
+
+makeSetupHook {
+  name = "${lib.getName swiftpm}-hook-${lib.getVersion swiftpm}";
+  propagatedBuildInputs = [
+    swiftpmUnpackHook
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    # SwiftPM requires these tools for builds on Darwin.
+    # It also requires xcrun, which is already part of the Darwin stdenv.
+    llvm_libtool
+    vtool
+  ];
+  substitutions = {
+    inherit (stdenvNoCC.hostPlatform.extensions) sharedLibrary;
+    swiftPlatform = stdenv.hostPlatform.swift.platform;
+    install_name_tool = lib.getExe' llvmPackages_upstream.llvm "llvm-install-name-tool";
+    jq = lib.getExe jq;
+  };
+} ./setup-hook.sh
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/setup-hook.sh b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/setup-hook.sh
new file mode 100644
index 000000000000..2a76abd6a80e
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftpmHook/setup-hook.sh
@@ -0,0 +1,169 @@
+# shellcheck shell=bash
+
+swiftpm_addCVars() {
+    swiftLibDir='.*/lib/swift\(_static\)?/\(host\|@swiftPlatform@\)\(/plugins\|/plugins/testing\|/testing\)?$'
+    while IFS= read -d "" d; do
+        # Avoid adding paths that have already been added
+        if [[ "${swiftpmFlags-}" =~ \ $d\  ]]; then
+            continue
+        fi
+        # Only add the folder if it actually contains Swift modules.
+        if [ -n "$(ls "$d"/*.swiftmodule)" ]; then
+            appendToVar swiftpmFlags -Xswiftc -I -Xswiftc "$d"
+        fi
+        # Compiler plugins
+        if [[ "$d" =~ plugins(/testing)?$ && -n "$(ls "$d"/*@sharedLibrary@)" ]]; then
+            appendToVar swiftpmFlags -Xswiftc -plugin-path -Xswiftc "$d"
+        fi
+    done < <(find "$1" -type d -and -regex "$swiftLibDir" -print0)
+}
+
+addEnvHooks "$targetOffset" swiftpm_addCVars
+
+# Build using 'swift build'.
+swiftpmBuildPhase() {
+    runHook preBuild
+
+    local buildCores=1
+    if [ "${enableParallelBuilding-1}" ]; then
+        buildCores="$NIX_BUILD_CORES"
+    fi
+
+    local flagsArray=(
+        -j "$buildCores"
+        -c "${swiftpmBuildConfig-release}"
+        -Xswiftc -module-cache-path -Xswiftc "$NIX_BUILD_TOP/module-cache"
+    )
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
+
+    echoCmd 'SwiftPM flags' "${flagsArray[@]}"
+    TERM=dumb swift build --disable-sandbox "${flagsArray[@]}"
+
+    runHook postBuild
+}
+
+if [ -z "${dontUseSwiftpmBuild-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=swiftpmBuildPhase
+fi
+
+# Check using 'swift test'.
+swiftpmCheckPhase() {
+    runHook preCheck
+
+    local buildCores=1
+    if [ "${enableParallelBuilding-1}" ]; then
+        buildCores="$NIX_BUILD_CORES"
+    fi
+
+    local flagsArray=(
+        -j "$buildCores"
+        -c "${swiftpmBuildConfig-release}"
+    )
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
+
+    echoCmd 'check flags' "${flagsArray[@]}"
+    TERM=dumb swift test "${flagsArray[@]}"
+
+    runHook postCheck
+}
+
+if [ -z "${dontUseSwiftpmCheck-}" ] && [ -z "${checkPhase-}" ]; then
+    checkPhase=swiftpmCheckPhase
+fi
+
+# Helper used to find the binary output path.
+# Useful for performing the installPhase of swiftpm packages.
+swiftpmBinPath() {
+    local flagsArray=(
+        -c "${swiftpmBuildConfig-release}"
+    )
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
+
+    swift build --show-bin-path "${flagsArray[@]}"
+}
+
+# TODO: Support static libraries.
+swiftpmInstallPhase() {
+    runHook preInstall
+
+    local products=$(swiftpmBinPath)
+    while IFS= read -d "" exe; do
+        install -D -m 755 "$products/$exe" "${!outputBin}/bin/$exe"
+    done < <(swift package dump-package | @jq@ --raw-output0 '.products[] | select(.type | has("executable")) | .name')
+
+    local libsToInstall=()
+    local modulesToInstall=()
+
+    while IFS= read -d "" library; do
+        if [ -e "$products/lib$library@sharedLibrary@" ]; then
+            if isMachO "$products/lib$library@sharedLibrary@"; then
+                @install_name_tool@ "$products/lib$library@sharedLibrary@" \
+                    -id "${!outputLib}/lib/lib$library@sharedLibrary@"
+            fi
+            appendToVar libsToInstall "$products/lib$library@sharedLibrary@"
+        fi
+        if [ -e "$products/$library.swiftmodule" ]; then
+            appendToVar modulesToInstall "$products/$library.swiftmodule"
+        fi
+        if [ -e "$products/Modules/$library.swiftmodule" ]; then
+           appendToVar modulesToInstall "$products/Modules/$library.swiftmodule"
+        fi
+    done < <(swift package dump-package | @jq@ --raw-output0 '.products[] | select(.type | has("library")) | .name')
+
+    if [ -n "${libsToInstall}" ]; then
+        install -D -t "${!outputLib}/lib" "${libsToInstall[@]}"
+        # Only install modules if there are any library products.
+        if [ -n "${modulesToInstall}" ]; then
+            install -D -t "${!outputInclude}/lib/swift/@swiftPlatform@" "${modulesToInstall[@]}"
+        fi
+    fi
+
+    runHook postInstall
+}
+
+if [ -z "${dontUseSwiftpmInstall-}" ] && [ -z "${installPhase-}" ]; then
+    installPhase=swiftpmInstallPhase
+fi
+
+# Based on CMake’s setup-hook
+makeSwiftPMFindLibs() {
+    local -A swiftpmLibFlags
+    isystem_seen=
+    iframework_seen=
+    for flag in ${NIX_CFLAGS_COMPILE-}; do
+        if test -n "$isystem_seen" && test -d "$flag"; then
+            isystem_seen=
+            swiftpmLibFlags["${flag}"]="-Xcc -isystem -Xcc"
+        elif test -n "$iframework_seen" && test -d "$flag"; then
+            iframework_seen=
+            swiftpmLibFlags["${flag}"]="-Xcc -iframework -Xcc"
+        else
+            isystem_seen=
+            iframework_seen=
+            case $flag in
+            -I*)
+                swiftpmLibFlags["${flag:2}"]="-Xcc -I -Xcc"
+                ;;
+            -L*)
+                swiftpmLibFlags["${flag:2}"]="-Xlinker -L -Xlinker"
+                ;;
+            -F*)
+                swiftpmLibFlags["${flag:2}"]="-Xcc -F -Xcc"
+                ;;
+            -isystem)
+                isystem_seen=1
+                ;;
+            -iframework)
+                iframework_seen=1
+                ;;
+            esac
+        fi
+    done
+    for flag in "${!swiftpmLibFlags[@]}"; do
+        appendToVar swiftpmFlags ${swiftpmLibFlags["${flag}"]} "$flag"
+    done
+}
+
+# not using setupHook, because it could be a setupHook adding additional
+# include flags to NIX_CFLAGS_COMPILE
+postHooks+=(makeSwiftPMFindLibs)
