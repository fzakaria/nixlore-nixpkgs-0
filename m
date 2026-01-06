From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3.pkgs.scipy: use finalAttrs & make updates easier
Date: Tue, 06 Jan 2026 13:59:38 +0000
Message-ID: <477443.patch.05c1eb054199@nixpkgs.nixlore.dev>
In-Reply-To: <477443@nixpkgs.nixlore.dev>
References: <477443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477443/commits/05c1eb054199cc902b610dfb28e3f472c8f28721
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since these datasets haven't been changed for a while, and they are not
tied to a specific scipy version, it should be safe enough to put them
in the passthru, and make it easy to verify their hashes are up-to-date.

Also, using `buildConfig` Nix attribute set for the cross file .ini file
makes it easy to override it.
---
 .../python-modules/scipy/default.nix          | 86 +++++++++----------
 .../python-modules/scipy/update.sh            | 31 -------
 2 files changed, 42 insertions(+), 75 deletions(-)
 delete mode 100755 pkgs/development/python-modules/scipy/update.sh

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index c5b1f9d3a3f6..f557fc5c116f 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  writeText,
+  writeTextFile,
   python,
   buildPythonPackage,
   fetchFromGitHub,
@@ -43,45 +43,16 @@
   sage,
 }:
 
-let
+buildPythonPackage (finalAttrs: {
   pname = "scipy";
-  # DON'T UPDATE THESE ATTRIBUTES MANUALLY - USE:
-  #
-  #     nix-shell maintainers/scripts/update.nix --argstr package python3.pkgs.scipy
-  #
-  # The update script uses sed regexes to replace them with the updated hashes.
   version = "1.16.3";
-  srcHash = "sha256-2NVmsJqsUjWSD7oEJhRkRjbKvqwikBJenAhBio/+IuU=";
-  datasetsHashes = {
-    ascent = "1qjp35ncrniq9rhzb14icwwykqg2208hcssznn3hz27w39615kh3";
-    ecg = "1bwbjp43b7znnwha5hv6wiz3g0bhwrpqpi75s12zidxrbwvd62pj";
-    face = "11i8x29h80y7hhyqhil1fg8mxag5f827g33lhnsf44qk116hp2wx";
-  };
-  datasets = lib.mapAttrs (
-    d: hash:
-    fetchurl {
-      url = "https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat";
-      sha256 = hash;
-    }
-  ) datasetsHashes;
-  # Additional cross compilation related properties that scipy reads in scipy/meson.build
-  crossFileScipy = writeText "cross-file-scipy.conf" ''
-    [properties]
-    numpy-include-dir = '${numpy.coreIncludeDir}'
-    pythran-include-dir = '${pythran}/${python.sitePackages}/pythran'
-    host-python-path = '${python.interpreter}'
-    host-python-version = '${python.pythonVersion}'
-  '';
-in
-buildPythonPackage {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipy";
     repo = "scipy";
-    tag = "v${version}";
-    hash = srcHash;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2NVmsJqsUjWSD7oEJhRkRjbKvqwikBJenAhBio/+IuU=";
     fetchSubmodules = true;
   };
 
@@ -189,7 +160,7 @@ buildPythonPackage {
       d: dpath:
       # Actually copy the datasets
       "cp ${dpath} scipy-data/${d}.dat"
-    ) datasets
+    ) finalAttrs.finalPackage.passthru.datasets
   ));
 
   mesonFlags = [
@@ -198,7 +169,7 @@ buildPythonPackage {
     # We always run what's necessary for cross compilation, which is passing to
     # meson the proper cross compilation related arguments. See also:
     # https://docs.scipy.org/doc/scipy/building/cross_compilation.html
-    "--cross-file=${crossFileScipy}"
+    "--cross-file=${finalAttrs.finalPackage.passthru.crossFile}"
     "-Duse-system-libraries=all"
   ];
 
@@ -229,26 +200,53 @@ buildPythonPackage {
 
   passthru = {
     inherit blas;
-    updateScript = [
-      ./update.sh
-      # Pass it this file name as argument
-      (builtins.unsafeGetAttrPos "pname" python.pkgs.scipy).file
-    ]
-    # Pass it the names of the datasets to update their hashes
-    ++ (builtins.attrNames datasetsHashes);
     tests = {
       inherit sage;
     };
+    # NOTE: Every once in a while, these hashes might need an update. Use:
+    #
+    #   nix build -Lf. --rebuild python3.pkgs.scipy.passthru.datasets
+    #
+    # To verify the hashes are correct.
+    datasetsHashes = {
+      ascent = "1qjp35ncrniq9rhzb14icwwykqg2208hcssznn3hz27w39615kh3";
+      ecg = "1bwbjp43b7znnwha5hv6wiz3g0bhwrpqpi75s12zidxrbwvd62pj";
+      face = "11i8x29h80y7hhyqhil1fg8mxag5f827g33lhnsf44qk116hp2wx";
+    };
+    datasets = lib.mapAttrs (
+      d: hash:
+      fetchurl {
+        url = "https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat";
+        sha256 = hash;
+      }
+    ) finalAttrs.finalPackage.passthru.datasetsHashes;
+    # Additional cross compilation related properties that scipy reads in scipy/meson.build
+    buildConfig = {
+      properties = {
+        numpy-include-dir = numpy.coreIncludeDir;
+        pythran-include-dir = "${pythran}/${python.sitePackages}/pythran";
+        host-python-path = python.interpreter;
+        host-python-version = python.pythonVersion;
+      };
+    };
+    crossFile = writeTextFile {
+      name = "cross-file-scipy.conf";
+      text = lib.generators.toINI {
+        mkKeyValue = lib.generators.mkKeyValueDefault {
+          mkValueString = v: "'${v}'";
+        } " = ";
+      } finalAttrs.finalPackage.passthru.buildConfig;
+    };
   };
 
   SCIPY_USE_G77_ABI_WRAPPER = 1;
 
   meta = {
-    changelog = "https://github.com/scipy/scipy/releases/tag/v${version}";
+    changelog = "https://github.com/scipy/scipy/releases/tag/v${finalAttrs.version}";
     description = "SciPy (pronounced 'Sigh Pie') is open-source software for mathematics, science, and engineering";
     downloadPage = "https://github.com/scipy/scipy";
     homepage = "https://www.scipy.org/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/scipy/update.sh b/pkgs/development/python-modules/scipy/update.sh
deleted file mode 100755
index c6b3dca49186..000000000000
--- a/pkgs/development/python-modules/scipy/update.sh
+++ /dev/null
@@ -1,31 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p jq nix-prefetch-github
-
-set -euo pipefail
-echoerr() { echo "$@" 1>&2; }
-
-fname="$1"
-echoerr got fname $fname
-shift
-datasets="$@"
-echoerr datasets are: "$@"
-latest_release=$(curl --silent https://api.github.com/repos/scipy/scipy/releases/latest)
-version=$(jq -r '.tag_name' <<<"$latest_release" | cut -c2-)
-# Update version, if needed
-if grep -q 'version = "'$version $fname; then
-    echo "Current version $version is the latest available, will update only datasets' hashes (don't take long)"
-else
-    echoerr got version $version
-    sed -i -E 's/(version = ").*(";)/\1'$version'\2/g' $fname
-    # Verify the sed command above did not fail
-    grep -q $version $fname
-    # Update srcHash
-    srcHash="$(nix-prefetch-github scipy scipy --rev v${version} --fetch-submodules | jq --raw-output .hash)"
-    sed -i -E 's#(srcHash = ").*(";)#\1'$srcHash'\2#g' $fname
-fi
-
-for d in $datasets; do
-    datasetHash=$(nix-prefetch-url "https://raw.githubusercontent.com/scipy/dataset-${d}/main/${d}.dat")
-    sed -i 's/'$d' = "[0-9a-z]\+/'$d' = "'$datasetHash'/g' $fname
-    echoerr updated hash for dataset "'$d'"
-done
