From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cmake: add passthru.tests.setup-hook-tests
Date: Wed, 22 Apr 2026 17:34:00 +0000
Message-ID: <512469.patch.be7b7f5b5820@nixpkgs.nixlore.dev>
In-Reply-To: <512469@nixpkgs.nixlore.dev>
References: <512469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512469/commits/be7b7f5b5820fdc6c3fe520d96669fb41fbd7963
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix             |   8 +
 pkgs/by-name/cm/cmake/test/helper.sh          |  32 +++
 .../by-name/cm/cmake/test/main-setup-hook.nix | 267 ++++++++++++++++++
 3 files changed, 307 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmake/test/helper.sh
 create mode 100644 pkgs/by-name/cm/cmake/test/main-setup-hook.nix

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 872157a17cb2..a0539a295579 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage, # for tests
   fetchurl,
   replaceVars,
   buildPackages,
@@ -215,6 +216,13 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false; # fails
 
   passthru = {
+    tests = {
+      main-setup-hook = callPackage ./test/main-setup-hook.nix {
+        inherit lib stdenv;
+        cmake = finalAttrs.finalPackage;
+      };
+    };
+
     updateScript = gitUpdater {
       url = "https://gitlab.kitware.com/cmake/cmake.git";
       rev-prefix = "v";
diff --git a/pkgs/by-name/cm/cmake/test/helper.sh b/pkgs/by-name/cm/cmake/test/helper.sh
new file mode 100644
index 000000000000..b681352eef87
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/test/helper.sh
@@ -0,0 +1,32 @@
+# shellcheck shell=bash
+
+testDeclaredType() {
+    local varName="$1"
+    local typeFlag="$2"
+
+    local typeFlagGot
+
+    if ! [[ "$(declare -p "$varName")" =~ ^"declare "(-[^\ ]+)" $varName".* ]]; then
+        echo "ERROR: ${name-testDeclaredType}: variable $varName is not declared." >&2
+        return 1
+    fi
+
+    typeFlagGot="${BASH_REMATCH[1]}"
+
+    if [[ "$typeFlag" != "$typeFlagGot" ]]; then
+        echo "ERROR: ${name-testDeclaredType}: Unexpected declare type flag of variable $varName. Expect ${typeFlag}, got ${typeFlagGot}." >&2
+        return 1
+    fi
+}
+
+# See https://stackoverflow.com/questions/3685970/check-if-a-bash-array-contains-a-value/8574392#8574392
+containsArg() {
+    local val="$1"
+    shift
+    for arg; do
+        if [[ "$arg" == "$val" ]]; then
+            return 0
+        fi
+    done
+    return 1
+}
diff --git a/pkgs/by-name/cm/cmake/test/main-setup-hook.nix b/pkgs/by-name/cm/cmake/test/main-setup-hook.nix
new file mode 100644
index 000000000000..df339625c112
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/test/main-setup-hook.nix
@@ -0,0 +1,267 @@
+/*
+  For quick testing:
+  NIX_PATH="nixpkgs=$(nix eval --raw .?ref=<remote master branch>#path)" nix build \
+    --no-link --print-out-paths -L \
+    -f pkgs/by-name/cm/cmake/test/main-setup-hook.nix \
+    --arg pkgs "import <nixpkgs> { }" \
+    --arg cmakeTesting "(import ./. { }).cmakeMinimal"
+*/
+{
+  lib ? pkgs.lib,
+  stdenv ? pkgs.stdenv,
+  buildPackages ? pkgs.buildPackages,
+  testers ? pkgs.testers,
+  cmake ? pkgs.cmake,
+  cmakeTesting ? cmake,
+  pkgs ? { },
+}@deps:
+lib.makeExtensible (
+  final:
+  lib.recurseIntoAttrs {
+    cmakeFlags-structured = stdenv.mkDerivation (finalAttrs: {
+      name = "test-cmakeFlags-structured";
+
+      __structuredAttrs = true;
+
+      cmakeEntries = {
+        EXAMPLE_STRING = "Alice";
+        EXAMPLE_BOOL_TRUE = true;
+        EXAMPLE_BOOL_FALSE = false;
+        EXAMPLE_INT = 42;
+      };
+
+      expectedShareDocName = "cmake-project-mock";
+
+      cmakeListsText = ''
+        cmake_minimum_required(VERSION 3.15)
+        project("${finalAttrs.expectedShareDocName}")
+      '';
+
+      nativeBuildInputs = [
+        cmake
+        pkgs.jq
+      ]
+      ++
+        lib.optionals (deps ? cmakeTesting)
+          (cmakeTesting.override { inherit buildPackages; }).setupHooks;
+
+      unpackPhase = ''
+        printf "%s" "$cmakeListsText" > CMakeLists.txt
+      '';
+
+      dontExecuteCMake = true;
+
+      buildPhase = ''
+        declare -p cmakeEntries >> cmakeFlags.sh
+        declare -p cmakeFlags >> cmakeFlags.sh
+
+        declare -a cmakeEntryFlagsFromVar=()
+        concatCMakeEntryFlagsTo cmakeEntryFlagsFromVar cmakeEntries
+        declare -p cmakeEntryFlagsFromVar >> cmakeFlags.sh
+        declare -a cmakeEntryFlags=()
+        concatCMakeEntryFlagsTo cmakeEntryFlags
+        declare -p cmakeEntryFlags >> cmakeFlags.sh
+      '';
+
+      doCheck = true;
+
+      nativeCheckInputs = [
+        ./helper.sh
+      ];
+
+      expectedCMakeFlagsTypeFlag = "-a";
+
+      canonicalCMakeEntriesBoolAttrs = lib.mapAttrs (n: v: if v then "ON" else "OFF") (
+        lib.filterAttrs (n: lib.isBool) finalAttrs.cmakeEntries
+      );
+      canonicalCMakeEntries = finalAttrs.cmakeEntries // finalAttrs.canonicalCMakeEntriesBoolAttrs;
+
+      checkPhase = ''
+        source cmakeFlags.sh
+
+        parsedShareDocName="$(parseShareDocName)"
+        if [[ "$parsedShareDocName" != "$expectedShareDocName" ]]; then
+          echo "ERROR: $name: Expect parseShareDocName to get the string $expectedShareDocName, got $parsedShareDocName" >&2
+          exit 1
+        fi
+
+        testDeclaredType cmakeEntries "-A"
+        testDeclaredType cmakeFlags "$expectedCMakeFlagsTypeFlag"
+
+        if ! diff -u \
+          <(printf '%s\n' "''${cmakeEntryFlagsFromVar[@]}" | sort) \
+          <(printf '%s\n' "''${cmakeEntryFlags[@]}" | sort); then
+          echo "ERROR: $name: cmakeEntryFlagsFromVar and cmakeEntryFlags mismatched." >&2
+          exit 1
+        fi
+
+        if (( ''${#cmakeEntries[@]} != ''${#cmakeEntryFlags[@]} )); then
+          echo "ERROR: $name: Expect cmakeEntries to convert to ''${#cmakeEntries[@]} flags, got ''${#cmakeEntryFlags[@]}." >&2
+          exit 1
+        fi
+
+        for _flag in "''${cmakeEntryFlags[@]}"; do
+          if ! [[ "$_flag" =~ ^-D ]]; then
+            echo "ERROR: $name: Expect every converted cmakeEntries flags to prefix with -D, got ''$_flag." >&2
+          fi
+        done
+
+        for _key in "''${!canonicalCMakeEntriesBoolAttrs[@]}"; do
+          _valCanonical=$(canonicaliseCMakeBool "''${cmakeEntries[$_key]}")
+          if [[ "$_valCanonical" != "''${canonicalCMakeEntriesBoolAttrs[$_key]}" ]]; then
+            echo "ERROR: $name: Expect the canonicalised boolean value of cmakeEntries[$_key] to be ''${canonicalCMakeEntriesBoolAttrs[$_key]}, got $_valCanonical" >&2
+            echo "  The original value of cmakeEntries[$_key] is ''${cmakeEntries[$_key]}" >&2
+            exit 1
+          fi
+        done
+
+        for _key in "''${!canonicalCMakeEntries[@]}"; do
+          if [[ "''${cmakeEntries[$_key]}" != "''${canonicalCMakeEntries[$_key]}" ]]; then
+            echo "ERROR: $name: Expect cmakeEntries[$_key] to be ''${canonicalCMakeEntries[$_key]}, got ''${cmakeEntries[$_key]}" >&2
+            exit 1
+          fi
+        done
+      '';
+
+      installPhase = ''
+        mkdir -p "$out/bin"
+        install cmakeFlags.sh "$out/bin"
+      '';
+    });
+
+    cmakeFlags-structured-null = testers.testBuildFailure (
+      final.cmakeFlags-structured.overrideAttrs (
+        finalAttrs: previousAttrs: {
+          name = "test-cmakeFlags-structured-null";
+          cmakeEntries = previousAttrs.cmakeEntries or { } // {
+            EXAMPLE_NULL = null;
+          };
+        }
+      )
+    );
+
+    cmakeFlags-structured-list = testers.testBuildFailure (
+      final.cmakeFlags-structured.overrideAttrs (
+        finalAttrs: previousAttrs: {
+          name = "test-cmakeFlags-structured-list";
+          cmakeEntries = previousAttrs.cmakeEntries or { } // {
+            EXAMPLE_LIST = [ ];
+          };
+        }
+      )
+    );
+
+    cmakeFlags-structured-attrset = testers.testBuildFailure (
+      final.cmakeFlags-structured.overrideAttrs (
+        finalAttrs: previousAttrs: {
+          name = "test-cmakeFlags-structured-attrset";
+          cmakeEntries = previousAttrs.cmakeEntries or { } // {
+            EXAMPLE_ATTRSET = { };
+          };
+        }
+      )
+    );
+
+    cmakeFlags-structured-joinCMakeEntryFlags = final.cmakeFlags-structured.overrideAttrs (
+      finalAttrs: previousAttrs: {
+        name = "test-cmakeFlags-structured-joinCMakeEntryFlags";
+
+        joinCMakeEntryFlags = true;
+
+        postCheck = previousAttrs.postCheck or "" + ''
+          for _flag in "''${cmakeEntryFlags[@]}"; do
+            if ! containsArg "$_flag" "''${cmakeFlags[@]}"; then
+              echo "ERROR: $name: Expect cmakeFlags to contain all flags from cmakeEntries as joinCMakeEntryFlags=$joinCMakeEntryFlags, found $_flag missing." >&2
+              exit 1
+            fi
+          done
+        '';
+      }
+    );
+
+    cmakeFlags-structured-no-joinCMakeEntryFlags = final.cmakeFlags-structured.overrideAttrs (
+      finalAttrs: previousAttrs: {
+        name = "test-cmakeFlags-structured-no-joinCMakeEntryFlags";
+
+        joinCMakeEntryFlags = false;
+
+        postCheck = previousAttrs.postCheck or "" + ''
+          for _flag in "''${cmakeEntryFlags[@]}"; do
+            if containsArg "$_flag" "''${cmakeFlags[@]}"; then
+              echo "ERROR: $name: Expect cmakeEntries to separate from cmakeFlags as joinCMakeEntryFlags=$joinCMakeEntryFlags, found $_flag in cmakeFlags." >&2
+              exit 1
+            fi
+          done
+        '';
+      }
+    );
+
+    cmakeFlags-unstructured = final.cmakeFlags-structured.overrideAttrs (
+      finalAttrs: previousAttrs: {
+        __structuredAttrs = false;
+        name = "test-cmakeFlags-unstructured";
+
+        expectedCMakeFlagsTypeFlag = "-x";
+
+        cmakeEntries = null;
+        canonicalCMakeEntries = null;
+        canonicalCMakeEntriesBoolAttrs = null;
+
+        preConfigure = previousAttrs.preConfigure or "" + ''
+          ${
+            (lib.replaceString "declare -A cmakeEntries=" "cmakeEntries+=" (
+              lib.toShellVar "cmakeEntries" final.cmakeFlags-structured.cmakeEntries
+            ))
+          }
+          ${lib.toShellVar "canonicalCMakeEntriesBoolAttrs" final.cmakeFlags-structured.canonicalCMakeEntriesBoolAttrs}
+        '';
+      }
+    );
+
+    cmakeFlags-unstructured-with-initial-cmakeFlags = final.cmakeFlags-unstructured.overrideAttrs (
+      finalAttrs: previousAttrs: {
+        name = "cmakeFlags-unstructured-with-initial-cmakeFlags";
+
+        expectedCMakeFlagsTypeFlag = "-x";
+
+        preConfigure = previousAttrs.preConfigure or "" + ''
+          declare -a initialCMakeFlags=(--foo --bar)
+          prependToVar cmakeFlags "''${initialCMakeFlags}"
+        '';
+
+        postCheck = previousAttrs.postCheck or "" + ''
+          declare -a _flagArray_cmakeFlags=()
+          concatTo _flagArray_cmakeFlags cmakeFlags
+          for _flag in "''${initialCMakeFlags[@]}"; do
+            if ! containsArg "$_flag" "''${cmakeFlags[@]}"; then
+              echo "ERROR: $name: $_flag in initialCMakeFlags missing in cmakeFlags after cmakeConfigurePhase." >&2
+              exit 1
+            fi
+          done
+        '';
+      }
+    );
+
+    cmakeFlags-unstructured-with-initial-array = final.cmakeFlags-unstructured.overrideAttrs (
+      finalAttrs: previousAttrs: {
+        name = "cmakeFlags-unstructured-with-initial-array";
+
+        expectedCMakeFlagsTypeFlag = "-ax";
+
+        preConfigure = previousAttrs.preConfigure or "" + ''
+          declare -a initialCMakeFlags=(--foo --bar)
+          cmakeFlags=("''${initialCMakeFlags[@]}")
+        '';
+
+        postCheck = previousAttrs.postCheck or "" + ''
+          for _flag in "''${initialCMakeFlags[@]}"; do
+            if ! containsArg "$_flag" "''${cmakeFlags[@]}"; then
+              echo "ERROR: $name: $_flag in initialCMakeFlags missing in cmakeFlags after cmakeConfigurePhase." >&2
+              exit 1
+            fi
+          done
+        '';
+      }
+    );
+  }
+)
