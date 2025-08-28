From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/99] cudaPackages.tests.cudnn-frontend: init
Date: Thu, 28 Aug 2025 00:23:54 +0000
Message-ID: <437723.patch.d027f0a54379@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/d027f0a54379aa50e1af990711d9a8637cca678c
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../tests/cudnn-frontend/legacy_samples.nix   | 39 +++++++++++++++++++
 .../packages/tests/cudnn-frontend/samples.nix | 38 ++++++++++++++++++
 .../packages/tests/cudnn-frontend/tests.nix   | 38 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/tests/cudnn-frontend/legacy_samples.nix
 create mode 100644 pkgs/development/cuda-modules/packages/tests/cudnn-frontend/samples.nix
 create mode 100644 pkgs/development/cuda-modules/packages/tests/cudnn-frontend/tests.nix

diff --git a/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/legacy_samples.nix b/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/legacy_samples.nix
new file mode 100644
index 000000000000..ae3226b5a753
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/legacy_samples.nix
@@ -0,0 +1,39 @@
+{
+  cudaNamePrefix,
+  cudnn-frontend,
+  jq,
+  lib,
+  writeShellApplication,
+}:
+let
+  inherit (lib.meta) getExe';
+in
+writeShellApplication {
+  derivationArgs = {
+    __structuredAttrs = true;
+    strictDeps = true;
+  };
+  name = "${cudaNamePrefix}-tests-cudnn-frontend-legacy-samples";
+  runtimeInputs = [
+    cudnn-frontend.legacy_samples
+    jq
+  ];
+  text = ''
+    args=( "${getExe' cudnn-frontend.legacy_samples "legacy_samples"}" )
+
+    if (( $# != 0 ))
+    then
+      args+=( "$@" )
+      "''${args[@]}"
+    else
+      args+=(
+        --success
+        --rng-seed=0
+        --reporter=json
+        exclude:"Scale Bias Conv BNGenstats with CPU Reference"
+      )
+      echo "Running with default arguments: ''${args[*]}" >&2
+      "''${args[@]}" | jq
+    fi
+  '';
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/samples.nix b/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/samples.nix
new file mode 100644
index 000000000000..0aa16703acda
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/samples.nix
@@ -0,0 +1,38 @@
+{
+  cudaNamePrefix,
+  cudnn-frontend,
+  jq,
+  lib,
+  writeShellApplication,
+}:
+let
+  inherit (lib.meta) getExe';
+in
+writeShellApplication {
+  derivationArgs = {
+    __structuredAttrs = true;
+    strictDeps = true;
+  };
+  name = "${cudaNamePrefix}-tests-cudnn-frontend-samples";
+  runtimeInputs = [
+    cudnn-frontend.samples
+    jq
+  ];
+  text = ''
+    args=( "${getExe' cudnn-frontend.samples "samples"}" )
+
+    if (( $# != 0 ))
+    then
+      args+=( "$@" )
+      "''${args[@]}"
+    else
+      args+=(
+        --success
+        --rng-seed=0
+        --reporter=json
+      )
+      echo "Running with default arguments: ''${args[*]}" >&2
+      "''${args[@]}" | jq
+    fi
+  '';
+}
diff --git a/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/tests.nix b/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/tests.nix
new file mode 100644
index 000000000000..d0949a0f53e6
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/cudnn-frontend/tests.nix
@@ -0,0 +1,38 @@
+{
+  cudaNamePrefix,
+  cudnn-frontend,
+  jq,
+  lib,
+  writeShellApplication,
+}:
+let
+  inherit (lib.meta) getExe';
+in
+writeShellApplication {
+  derivationArgs = {
+    __structuredAttrs = true;
+    strictDeps = true;
+  };
+  name = "${cudaNamePrefix}-tests-cudnn-frontend-tests";
+  runtimeInputs = [
+    cudnn-frontend.tests
+    jq
+  ];
+  text = ''
+    args=( "${getExe' cudnn-frontend.tests "tests"}" )
+
+    if (( $# != 0 ))
+    then
+      args+=( "$@" )
+      "''${args[@]}"
+    else
+      args+=(
+        --success
+        --rng-seed=0
+        --reporter=json
+      )
+      echo "Running with default arguments: ''${args[*]}" >&2
+      "''${args[@]}" | jq
+    fi
+  '';
+}
