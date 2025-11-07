From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] arrayUtilities.getRunpathEntries: init
Date: Fri, 07 Nov 2025 09:39:15 +0000
Message-ID: <459416.patch.caac26618a61@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416/commits/caac26618a611d589842681d007b93f28f44eb3f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../getRunpathEntries/getRunpathEntries.bash  |  49 +++++++++
 .../getRunpathEntries/package.nix             |  15 +++
 .../getRunpathEntries/tests.nix               | 101 ++++++++++++++++++
 3 files changed, 165 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash
 create mode 100644 pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/package.nix
 create mode 100644 pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/tests.nix

diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash
new file mode 100644
index 000000000000..d52291eb5354
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/getRunpathEntries.bash
@@ -0,0 +1,49 @@
+# shellcheck shell=bash
+
+# getRunpathEntries
+# Append the runpath entries of the dynamically linked ELF file at path to the indexed array referenced by
+# outputArrRef.
+#
+# NOTE: This function does not check if path is a valid ELF file.
+#
+# Arguments:
+# - path: a path to an ELF file with a dynamic section
+# - outputArrRef: a reference to an indexed array (mutated only by appending)
+#
+# Returns 0 if the file is dynamically linked and the runpath was appended to the output array.
+# Returns 1 if patchelf fails (e.g., the ELF file is not dynamically linked, so patchelf fails to print the rpath).
+getRunpathEntries() {
+  if (($# != 2)); then
+    nixErrorLog "expected two arguments!"
+    nixErrorLog "usage: getRunpathEntries path outputArrRef"
+    exit 1
+  fi
+
+  local -r path="$1"
+  local -rn outputArrRef="$2"
+
+  if [[ ! -f $path ]]; then
+    nixErrorLog "first argument path $path is not a file"
+    exit 1
+  elif ! isDeclaredArray "${!outputArrRef}"; then
+    nixErrorLog "second argument outputArrRef must be a reference to an indexed array"
+    exit 1
+  fi
+
+  # Declare runpath separately to avoid masking the return value of patchelf.
+  local runpath
+  # Files that are not dynamically linked cause patchelf to exit with a non-zero status and print to stderr.
+  # If patchelf fails to print the rpath, we assume the file is not dynamically linked.
+  runpath="$(patchelf --print-rpath "$path" 2>/dev/null)" || return 1
+
+  # If the runpath is empty and we feed it to mapfile, it gives us a singleton array with an empty string.
+  # We want to avoid that, so we check if the runpath is empty before trying to populate runpathEntries.
+  local -a runpathEntries=()
+  if [[ -n $runpath ]]; then
+    mapfile -d ':' -t runpathEntries < <(echo -n "$runpath")
+  fi
+
+  outputArrRef+=("${runpathEntries[@]}")
+
+  return 0
+}
diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/package.nix b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/package.nix
new file mode 100644
index 000000000000..8214a85052f2
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/package.nix
@@ -0,0 +1,15 @@
+{
+  callPackages,
+  isDeclaredArray,
+  makeSetupHook,
+  patchelf,
+}:
+makeSetupHook {
+  name = "getRunpathEntries";
+  propagatedBuildInputs = [
+    isDeclaredArray
+    patchelf
+  ];
+  passthru.tests = callPackages ./tests.nix { };
+  meta.description = "Appends runpath entries of a file to an array";
+} ./getRunpathEntries.bash
diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/tests.nix b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/tests.nix
new file mode 100644
index 000000000000..d6d84ba5f485
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/arrayUtilities/getRunpathEntries/tests.nix
@@ -0,0 +1,101 @@
+# NOTE: Tests related to getRunpathEntries go here.
+{
+  emptyFile,
+  getRunpathEntries,
+  hello,
+  lib,
+  pkgsStatic,
+  stdenv,
+  testers,
+}:
+let
+  inherit (lib.attrsets) recurseIntoAttrs;
+  inherit (testers)
+    shellcheck
+    shfmt
+    testBuildFailure'
+    testEqualArrayOrMap
+    ;
+
+  check =
+    {
+      name,
+      elfFile,
+      runpathEntries,
+    }:
+    (testEqualArrayOrMap {
+      inherit name;
+      expectedArray = runpathEntries;
+      script = ''
+        set -eu
+        nixLog "running getRunpathEntries with ''${elfFile@Q} to populate actualArray"
+        getRunpathEntries "$elfFile" actualArray || {
+          nixErrorLog "getRunpathEntries failed"
+          exit 1
+        }
+      '';
+    }).overrideAttrs
+      (prevAttrs: {
+        inherit elfFile;
+        nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [ getRunpathEntries ];
+        meta = prevAttrs.meta or { } // {
+          platforms = lib.platforms.linux;
+        };
+      });
+in
+recurseIntoAttrs {
+  shellcheck = shellcheck {
+    name = "getRunpathEntries";
+    src = ./getRunpathEntries.bash;
+  };
+
+  shfmt = shfmt {
+    name = "getRunpathEntries";
+    src = ./getRunpathEntries.bash;
+  };
+}
+# Only tested on Linux.
+// lib.optionalAttrs stdenv.hostPlatform.isLinux {
+  # Not an ELF file
+  notElfFileFails = testBuildFailure' {
+    name = "notElfFileFails";
+    drv = check {
+      name = "notElfFile";
+      elfFile = emptyFile;
+      runpathEntries = [ ];
+    };
+    expectedBuilderLogEntries = [
+      "getRunpathEntries failed"
+    ];
+  };
+
+  # Not a dynamic ELF file
+  staticElfFileFails = testBuildFailure' {
+    name = "staticElfFileFails";
+    drv = check {
+      name = "staticElfFile";
+      elfFile = lib.getExe pkgsStatic.hello;
+      runpathEntries = [ ];
+    };
+    expectedBuilderLogEntries = [
+      "getRunpathEntries failed"
+    ];
+  };
+
+  hello = check {
+    name = "hello";
+    elfFile = lib.getExe hello;
+    runpathEntries = [
+      "${lib.getLib stdenv.cc.libc}/lib"
+    ];
+  };
+
+  libstdcplusplus = check {
+    name = "libstdcplusplus";
+    elfFile = "${lib.getLib stdenv.cc.cc}/lib/libstdc++.so";
+    runpathEntries = [
+      "${lib.getLib stdenv.cc.cc}/lib"
+      "${lib.getLib stdenv.cc.libc}/lib"
+    ];
+  };
+}
