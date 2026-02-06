From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] electron.wrapElectronHook: init
Date: Fri, 06 Feb 2026 18:01:38 +0000
Message-ID: <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711/commits/a84cf49a7a270a88d0edb9138f4e26d32a847eed
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/electron/binary/generic.nix         |  10 +-
 .../tools/electron/hooks/default.nix          |  42 +++++++
 .../electron/hooks/electron-wrap-hook.sh      | 107 ++++++++++++++++++
 pkgs/development/tools/electron/wrapper.nix   |   8 +-
 4 files changed, 161 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/tools/electron/hooks/default.nix
 create mode 100644 pkgs/development/tools/electron/hooks/electron-wrap-hook.sh

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index b864acdbba0f..7e3db0e153ec 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   makeWrapper,
   fetchurl,
   fetchzip,
@@ -89,10 +90,13 @@ let
 
   get = as: platform: as.${platform.system} or (throw "Unsupported system: ${platform.system}");
 
-  common = platform: {
+  common = platform: finalAttrs: {
     inherit pname version meta;
     src = fetcher version (get tags platform) (get hashes platform);
-    passthru.headers = headersFetcher version hashes.headers;
+    passthru = {
+      headers = headersFetcher finalAttrs.version hashes.headers;
+    }
+    // (callPackage ../hooks { electron = finalAttrs.finalPackage; });
   };
 
   electronLibPath = lib.makeLibraryPath [
@@ -211,7 +215,7 @@ let
 in
 stdenv.mkDerivation (
   finalAttrs:
-  lib.recursiveUpdate (common stdenv.hostPlatform) (
+  lib.recursiveUpdate (common stdenv.hostPlatform finalAttrs) (
     (if stdenv.hostPlatform.isDarwin then darwin else linux) finalAttrs
   )
 )
diff --git a/pkgs/development/tools/electron/hooks/default.nix b/pkgs/development/tools/electron/hooks/default.nix
new file mode 100644
index 000000000000..764873f390cb
--- /dev/null
+++ b/pkgs/development/tools/electron/hooks/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  replaceVars,
+  targetPackages,
+  makeBinaryWrapper,
+  electron,
+  # Test packages
+  mattermost-desktop,
+  rocketchat-desktop,
+  signal-desktop,
+}:
+# These must be in buildInputs so that the correct Electron is used, which is the
+# Electron for the host, not the Electron for the build machine, which would be the
+# one passed if this hook was in `nativeBuildInputs`. This is similar to how shebangs
+# are only patched if a dependency is in `buildInputs`
+#
+# We could pull Electron out of targetPackages, but it would be nice to support
+# overriding Electron and using the hook on the overidden electron.
+{
+  wrapElectronHook =
+    makeSetupHook
+      {
+        name = "wrap-electron-hook";
+        # Has to be in nativeBuildInputs so that it
+        # goes back 1 offset from buildInputs to nativeBuildInputs since the
+        # wrapper must be build->host
+        propagatedNativeBuildInputs = [
+          makeBinaryWrapper
+        ];
+
+        passthru.tests = {
+          inherit mattermost-desktop rocketchat-desktop signal-desktop;
+        };
+      }
+      (
+        replaceVars ./electron-wrap-hook.sh {
+          ELECTRON_PACKAGE = electron;
+        }
+      );
+}
diff --git a/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh b/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh
new file mode 100644
index 000000000000..7d6478be0831
--- /dev/null
+++ b/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh
@@ -0,0 +1,107 @@
+# shellcheck shell=bash
+
+wrapElectron() {
+  if (( $# < 2 )); then
+    echo "Usage: wrapElectron pathToWrap wrapperPath [electronWrapperArgs]"
+    echo ""
+    echo "  Required:"
+    echo "    pathToWrap: Path that Electron will execute"
+    echo "    wrapperPath: The path that the wrapper will be placed"
+    echo ""
+    echo "  Optional:"
+    echo "    electronWrapperArgs: Addtional arguments that will be appended to the wrapper"
+    echo ""
+    echo "  Example:"
+    echo '    wrapElectron "$out/share/app.asar" "$out/bin/myApp" --set COOL_ENV 1'
+    exit 1
+  fi
+
+  # Required args
+  local -r pathToWrap="$1"
+  local -r wrapperPath="$2"
+
+  # Pack the rest into the arg array
+  local -ar electronWrapperArgs=("${@:3}")
+
+  local -a electronWrapperArgsArray=(
+    # Actually launch the Electron program
+    "--add-flag" "$pathToWrap"
+  )
+
+  if [[ ! -v electronWrapPackaged || "$electronWrapPackaged" == "1" ]]; then
+    # This branch executes if the attribute is not defined, or is set to true.
+    #
+    # Tell Electron that it is being used in production regardless of how it was built
+    # electron-is-dev also supports this var.
+    electronWrapperArgsArray+=( "--set-default" "ELECTRON_FORCE_IS_PACKAGED" "1" )
+  fi
+
+  # Concat user args to the flags array
+  concatTo electronWrapperArgsArray electronWrapperArgs
+
+  makeWrapper "@ELECTRON_PACKAGE@/bin/electron" \
+    "$wrapperPath" \
+    "${electronWrapperArgsArray[@]}"
+
+  echo "wrapElectron: wrapped $pathToWrap with Electron using:"
+
+  local -ra tmp=("$wrapperPath" "${electronWrapperArgsArray[@]}")
+  echoCmd "makeWrapper" "${tmp[@]}"
+}
+
+wrapElectronHook() {
+  echo "Running wrapElectronHook..."
+
+  local pathToWrap findResult cmdProgram
+
+  # Check if the var is set, if so just use it.
+  if [[ -v wrapElectronPath ]]; then
+    # Use the user input
+    pathToWrap="$wrapElectronPath"
+  else
+    # If electronWrapPath is not set...
+    #
+    # Look for files named "app.asar", output results as null-terminated string, and store each string to an array
+    mapfile -t -d $'\0' findResult < <(find "${!outputBin:?}" -type f -a -name "app.asar" -print0)
+
+    # Ensure only one is found
+    if [[ ${#findResult[@]} -eq 0 ]]; then
+      echo "wrapElectronHook: did not find 'app.asar' in the bin output. Please supply the path to it with 'wrapElectronPath'"
+      exit 1
+    elif [[ ${#findResult[@]} -gt 1 ]]; then
+      echo "wrapElectronHook: found multiple 'app.asar' files:"
+      echo "${findResult[*]}"
+      echo "Please supply the path to wrap with 'wrapElectronPath'"
+      exit 1
+    else
+      # If there is only exactly one result, use it.
+      pathToWrap="${findResult[0]}"
+    fi
+  fi
+
+  # Check if electronWrapperName is set, and use that unconditionally if so.
+  if [[ -v electronWrapperName ]]; then
+    # User input
+    cmdProgram="$electronWrapperName"
+  elif [[ -v NIX_MAIN_PROGRAM ]]; then
+    # If not, check if meta.mainProgram has been set.
+    cmdProgram="$NIX_MAIN_PROGRAM"
+  else
+    # If neither...
+    echo "wrapElectronHook: \$mainProgram is not set so we don't know how to set the binary name."
+    echo "  To fix this set \`meta.mainProgram\` or \`electronWrapperName\`"
+    exit 1
+  fi
+
+  local -a electronWrapperArgsArray=()
+  concatTo electronWrapperArgsArray electronWrapperArgs
+
+  mkdir -p "${!outputBin}/bin"
+  wrapElectron "$pathToWrap" "${!outputBin}/bin/${cmdProgram}" "${electronWrapperArgsArray[@]}"
+
+  echo "wrapElectronHook finished."
+}
+
+if [[ -z "${dontWrapElectron-}" ]]; then
+  postInstallHooks+=(wrapElectronHook)
+fi
diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
index 5f4b61abc575..8ca63242fa16 100644
--- a/pkgs/development/tools/electron/wrapper.nix
+++ b/pkgs/development/tools/electron/wrapper.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  callPackage,
   electron-unwrapped,
   wrapGAppsHook3,
   makeWrapper,
@@ -9,7 +10,7 @@
   gtk4,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "electron";
   inherit (electron-unwrapped) version;
 
@@ -39,10 +40,11 @@ stdenv.mkDerivation {
   passthru = {
     unwrapped = electron-unwrapped;
     inherit (electron-unwrapped) headers dist;
-  };
+  }
+  // (callPackage ./hooks { electron = finalAttrs.finalPackage; });
 
   __structuredAttrs = true;
   strictDeps = true;
 
   inherit (electron-unwrapped) meta;
-}
+})
