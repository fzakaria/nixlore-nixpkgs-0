From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] cudaPackages.removeStubsFromRunpathHook: init
Date: Fri, 07 Nov 2025 09:39:16 +0000
Message-ID: <459416.patch.ee1f087ca267@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416/commits/ee1f087ca267ee2f17172db15a2ba59e5b5cb9c2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../removeStubsFromRunpathHook/package.nix    | 17 ++++
 .../removeStubsFromRunpathHook.bash           | 93 +++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/package.nix
 create mode 100644 pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash

diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/package.nix b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/package.nix
new file mode 100644
index 000000000000..f864f288280a
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/package.nix
@@ -0,0 +1,17 @@
+{
+  addDriverRunpath,
+  arrayUtilities,
+  autoFixElfFiles,
+  makeSetupHook,
+}:
+makeSetupHook {
+  name = "removeStubsFromRunpathHook";
+  propagatedBuildInputs = [
+    arrayUtilities.getRunpathEntries
+    autoFixElfFiles
+  ];
+
+  substitutions = {
+    driverLinkLib = addDriverRunpath.driverLink + "/lib";
+  };
+} ./removeStubsFromRunpathHook.bash
diff --git a/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
new file mode 100644
index 000000000000..da55951fa1ca
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/removeStubsFromRunpathHook/removeStubsFromRunpathHook.bash
@@ -0,0 +1,93 @@
+# shellcheck shell=bash
+
+# Only run the hook from nativeBuildInputs when strictDeps is set
+if [[ -n ${removeStubsFromRunpathHookOnce-} ]]; then
+  # shellcheck disable=SC2154
+  nixDebugLog "skipping sourcing removeStubsFromRunpathHook.bash (hostOffset=$hostOffset) (targetOffset=$targetOffset)" \
+    "because it has already been sourced"
+  return 0
+elif [[ -n ${strictDeps:-} ]] && ! ((hostOffset == -1 && targetOffset == 0)); then
+  nixDebugLog "skipping sourcing removeStubsFromRunpathHook.bash (hostOffset=$hostOffset) (targetOffset=$targetOffset)" \
+    "because it is not in nativeBuildInputs"
+  return 0
+fi
+
+declare -g removeStubsFromRunpathHookOnce=1
+
+nixLog "sourcing removeStubsFromRunpathHook.bash (hostOffset=$hostOffset) (targetOffset=$targetOffset)"
+
+# NOTE: Adding to prePhases to ensure all setup hooks are sourced prior to adding our hook.
+appendToVar prePhases removeStubsFromRunpathHookRegistration
+nixLog "added removeStubsFromRunpathHookRegistration to prePhases"
+
+# Registering during prePhases ensures that all setup hooks are sourced prior to installing ours,
+# allowing us to always go after autoAddDriverRunpath and autoPatchelfHook.
+removeStubsFromRunpathHookRegistration() {
+  local postFixupHook
+
+  for postFixupHook in "${postFixupHooks[@]}"; do
+    if [[ $postFixupHook == "autoFixElfFiles addDriverRunpath" ]]; then
+      nixLog "discovered 'autoFixElfFiles addDriverRunpath' in postFixupHooks; this hook should be unnecessary when" \
+        "linking against stub files!"
+    fi
+  done
+
+  postFixupHooks+=("autoFixElfFiles removeStubsFromRunpath")
+  nixLog "added removeStubsFromRunpath to postFixupHooks"
+
+  return 0
+}
+
+removeStubsFromRunpath() {
+  local libPath
+  local runpathEntry
+  local -a origRunpathEntries=()
+  local -a newRunpathEntries=()
+  local -r driverLinkLib="@driverLinkLib@"
+  local -i driverLinkLibSightings=0
+
+  if [[ $# -eq 0 ]]; then
+    nixErrorLog "no library path provided" >&2
+    exit 1
+  elif [[ $# -gt 1 ]]; then
+    nixErrorLog "too many arguments" >&2
+    exit 1
+  elif [[ $1 == "" ]]; then
+    nixErrorLog "empty library path" >&2
+    exit 1
+  else
+    libPath="$1"
+  fi
+
+  getRunpathEntries "$libPath" origRunpathEntries
+
+  # NOTE: Always pre-increment since (( 0 )) sets an exit code of 1.
+  for runpathEntry in "${origRunpathEntries[@]}"; do
+    case $runpathEntry in
+    # NOTE: This assumes all CUDA redistributables with stubs use cudaNamePrefix in name;
+    # that should be safe given the redistributables are built with buildRedist, which does
+    # this automatically.
+    # Match on (sub)directories named stubs or lib inside a stubs output.
+    *-cuda*/stubs|*-cuda*-stubs/lib*)
+      if ((driverLinkLibSightings)); then
+        # No need to add another copy of the driverLinkLib; just drop the stubs entry.
+        nixDebugLog "dropping $libPath runpath entry: $runpathEntry"
+      else
+        # We haven't observed a driverLinkLib yet, so replace the stubs entry with one.
+        nixDebugLog "replacing $libPath runpath entry: $runpathEntry -> $driverLinkLib"
+        newRunpathEntries+=("$driverLinkLib")
+        ((++driverLinkLibSightings))
+      fi
+      ;;
+
+    *)
+      nixDebugLog "keeping $libPath runpath entry: $runpathEntry"
+      newRunpathEntries+=("$runpathEntry")
+      [[ $runpathEntry == "$driverLinkLib" ]] && ((++driverLinkLibSightings))
+      ;;
+    esac
+  done
+
+  local -r newRunpath=$(concatStringsSep ":" newRunpathEntries)
+  patchelf --set-rpath "$newRunpath" "$libPath"
+}
