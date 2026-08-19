From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx: add updateScript
Date: Wed, 19 Aug 2026 02:20:14 +0000
Message-ID: <554152.patch.20b88b9b47ce@nixpkgs.nixlore.dev>
In-Reply-To: <554152@nixpkgs.nixlore.dev>
References: <554152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554152/commits/20b88b9b47ce586e95d124edfe871926b6b00314
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will take care of both mlx and its gguf-tools.

Assisted-by: Codex gpt-5.6-sol medium
---
 .../python-modules/mlx/default.nix            | 62 ++++++++++++-------
 pkgs/development/python-modules/mlx/update.sh | 26 ++++++++
 2 files changed, 66 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/mlx/update.sh

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index ef725c83ade8..d780dad3b28a 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -2,8 +2,14 @@
   lib,
   stdenv,
   buildPythonPackage,
+  common-updater-scripts,
+  curl,
   fetchFromGitHub,
+  nix,
+  nix-update,
   nanobind,
+  perl,
+  writeShellApplication,
 
   # build-system
   cmake,
@@ -31,7 +37,6 @@ let
   gguf-tools = fetchFromGitHub {
     owner = "antirez";
     repo = "gguf-tools";
-    # Tag from https://github.com/ml-explore/mlx/blob/v0.31.1/mlx/io/CMakeLists.txt#L14
     rev = "8fa6eb65236618e28fd7710a0fba565f7faa1848";
     hash = "sha256-15FvyPOFqTOr5vdWQoPnZz+mYH919++EtghjozDlnSA=";
   };
@@ -69,9 +74,6 @@ buildPythonPackage (finalAttrs: {
     export MAKEFLAGS+="''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"
   '';
 
-  # updates the wrong fetcher rev attribute
-  passthru.skipBulkUpdate = true;
-
   env = {
     PYPI_RELEASE = 1;
     CMAKE_ARGS = toString [
@@ -146,24 +148,40 @@ buildPythonPackage (finalAttrs: {
 
   # Additional testing by executing the example Python scripts supplied with mlx
   # using the version of the library we've built.
-  passthru.tests = {
-    mlxTest =
-      runCommand "run-mlx-examples"
-        {
-          buildInputs = [ mlx ];
-          nativeBuildInputs = [ python ];
-        }
-        ''
-          cp ${finalAttrs.src}/examples/python/logistic_regression.py .
-          ${python.interpreter} logistic_regression.py
-          rm logistic_regression.py
-
-          cp ${finalAttrs.src}/examples/python/linear_regression.py .
-          ${python.interpreter} linear_regression.py
-          rm linear_regression.py
-
-          touch $out
-        '';
+  passthru = {
+    inherit gguf-tools;
+
+    tests = {
+      mlxTest =
+        runCommand "run-mlx-examples"
+          {
+            buildInputs = [ mlx ];
+            nativeBuildInputs = [ python ];
+          }
+          ''
+            cp ${finalAttrs.src}/examples/python/logistic_regression.py .
+            ${python.interpreter} logistic_regression.py
+            rm logistic_regression.py
+
+            cp ${finalAttrs.src}/examples/python/linear_regression.py .
+            ${python.interpreter} linear_regression.py
+            rm linear_regression.py
+
+            touch $out
+          '';
+    };
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "mlx-update";
+      runtimeInputs = [
+        common-updater-scripts
+        curl
+        nix
+        nix-update
+        perl
+      ];
+      text = builtins.readFile ./update.sh;
+    });
   };
 
   meta = {
diff --git a/pkgs/development/python-modules/mlx/update.sh b/pkgs/development/python-modules/mlx/update.sh
new file mode 100644
index 000000000000..9955c415f1fa
--- /dev/null
+++ b/pkgs/development/python-modules/mlx/update.sh
@@ -0,0 +1,26 @@
+nix-update "$UPDATE_NIX_ATTR_PATH"
+
+version=$(nix eval --raw --file . "$UPDATE_NIX_ATTR_PATH.version")
+
+# Use perl multiline matching to extract the correct FetchContent_Declare.
+rev=$(
+  curl -fsSL "https://raw.githubusercontent.com/ml-explore/mlx/v$version/mlx/io/CMakeLists.txt" |
+    perl -0777 -ne '
+      if (/FetchContent_Declare\s*\(\s*gguflib\b.*?\bGIT_TAG\s+([^\s)]+)/s) {
+        print "$1\n";
+      }
+    '
+)
+if [[ -z "$rev" ]]; then
+  echo "Could not determine the gguf-tools revision for MLX $version" >&2
+  exit 1
+fi
+
+current_rev=$(nix eval --raw --file . "$UPDATE_NIX_ATTR_PATH.gguf-tools.rev")
+if [[ "$rev" != "$current_rev" ]]; then
+  update-source-version \
+    "$UPDATE_NIX_ATTR_PATH" \
+    --source-key=gguf-tools \
+    --rev="$rev" \
+    --ignore-same-version
+fi
