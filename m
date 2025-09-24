From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autoPatchelectronHook: init at 1.0.0
Date: Wed, 24 Sep 2025 17:10:44 +0000
Message-ID: <445839.patch.e7b94eba6056@nixpkgs.nixlore.dev>
In-Reply-To: <445839@nixpkgs.nixlore.dev>
References: <445839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445839/commits/e7b94eba60563d54b79116ef730fc5f573249cef
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../auto-wrap-electron.sh                     | 83 +++++++++++++++++++
 .../au/autoWrapElectronHook/package.nix       | 24 ++++++
 2 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/au/autoWrapElectronHook/auto-wrap-electron.sh
 create mode 100644 pkgs/by-name/au/autoWrapElectronHook/package.nix

diff --git a/pkgs/by-name/au/autoWrapElectronHook/auto-wrap-electron.sh b/pkgs/by-name/au/autoWrapElectronHook/auto-wrap-electron.sh
new file mode 100644
index 000000000000..dac629810519
--- /dev/null
+++ b/pkgs/by-name/au/autoWrapElectronHook/auto-wrap-electron.sh
@@ -0,0 +1,83 @@
+# shellcheck shell=bash
+set -eEuo pipefail
+
+pruneElectronFiles() {
+    local ignoreArray ignoreString
+    concatTo ignoreArray autoWrapElectronIgnore
+
+    # Concat the ignore array to a string for
+    # easier formatting
+    if [[ "${#ignoreArray[@]}" -gt 0 ]]; then
+      ignoreString="--ignore ${ignoreArray[*]}"
+    fi
+
+    # The rust program
+    prune-electron                      \
+        --electron "@ELECTRON_PACKAGE@" \
+        ${symlinkElectron:+--symlink}   \
+        ${ignoreString-}                \
+        "$@"
+}
+
+electronWrap() {
+  local electronWrapperArgsArray asarToWrap findResult cmdProgram
+
+  concatTo electronWrapperArgsArray electronWrapperArgs
+
+  if [[ -n "${electronAppAsar-}" ]]; then
+    # Use the user input
+    asarToWrap="$electronAppAsar"
+  else
+    # Look for files named "app.asar", output results as null-terminated string, and store each string to an array
+    mapfile -t -d $'\0' findResult < <(find "${!outputBin:?}" -type f -a -name "app.asar" -print0)
+
+    # Ensure only one is found
+    if [[ ${#findResult[@]} -eq 0 ]]; then
+      echo "Did not find 'app.asar' in the bin output. Please supply the path to it with 'electronAppAsar'"
+      exit 2
+    elif [[ ${#findResult[@]} -gt 1 ]]; then
+      printf "Found multiple 'app.asar' files:\n%s\nPlease supply the path to wrap with 'electronAppAsar'" "${findResult[*]}"
+      exit 2
+    else
+      asarToWrap="${findResult[0]}"
+    fi
+  fi
+
+  # Check that mainProgram is set
+  if [[ -n "${autoWrapElectronOutput-}" ]]; then
+    # User input
+    cmdProgram="${autoWrapElectronOutput-}"
+  elif [[ -n "${NIX_MAIN_PROGRAM-}" ]]; then
+    # meta.mainProgram
+    cmdProgram="${NIX_MAIN_PROGRAM-}"
+  else
+    echo "autoWrapElectronHook: \$mainProgram is not set so we don't know how to set the binary name." \
+         "  To fix this set \`mainProgram\` or \`autoWrapElectronOutput\`"
+    exit 2
+  fi
+
+  mkdir -p "${!outputBin}/bin"
+  makeWrapper "@ELECTRON_PACKAGE@/bin/electron" "${!outputBin}/bin/${cmdProgram}" \
+    --add-flags "$asarToWrap"                  \
+    "${electronWrapperArgsArray[@]}"
+
+  echo "autoWrapElectronHook: Electron wrapper running '$asarToWrap' placed in '${!outputBin}/bin/$cmdProgram'"
+}
+
+autoWrapElectronFixup() {
+    echo "autoWrapElectronHook: Starting..."
+
+    if [[ -z "${dontPruneElectronFiles-}" ]]; then
+        pruneElectronFiles -- "$(for output in $(getAllOutputNames); do
+            [ -e "${!output}" ] || continue
+            [ "${output}" = debug ] && continue
+            echo "${!output}"
+        done)"
+    fi
+
+    electronWrap
+
+    echo "autoWrapElectronHook: Done"
+}
+
+fixupOutputHooks+=(autoWrapElectronFixup)
diff --git a/pkgs/by-name/au/autoWrapElectronHook/package.nix b/pkgs/by-name/au/autoWrapElectronHook/package.nix
new file mode 100644
index 000000000000..3be831e7480c
--- /dev/null
+++ b/pkgs/by-name/au/autoWrapElectronHook/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  replaceVars,
+  targetPackages,
+  prune-electron,
+  makeBinaryWrapper,
+}:
+assert (lib.assertMsg (!targetPackages ? raw) "autoWrapElectronHook must be in nativeBuildInputs");
+makeSetupHook
+  {
+    name = "auto-wrap-electron-hook";
+    propagatedBuildInputs = [
+      prune-electron
+      makeBinaryWrapper
+    ];
+  }
+  (
+    replaceVars ./auto-wrap-electron.sh {
+      ELECTRON_PACKAGE =
+        if stdenv.hostPlatform.isLinux then targetPackages.electron else targetPackages.electron-bin;
+    }
+  )
