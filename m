From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cudaPackages.cccl: add upstream's CMake package test
Date: Thu, 12 Nov 2026 23:22:35 +0000
Message-ID: <587421.patch.d9e0a5fce33b@nixpkgs.nixlore.dev>
In-Reply-To: <587421@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421/commits/d9e0a5fce33b4943f27a3a97a2cea6a27e3a524a
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runs upstream's `test/cmake/test_export` against the installed tree.

Assisted-By: Claude Opus 5.5
---
 .../cuda-modules/packages/cccl/package.nix    |  2 +
 .../packages/cccl/tests/export.nix            | 56 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/cccl/tests/export.nix

diff --git a/pkgs/development/cuda-modules/packages/cccl/package.nix b/pkgs/development/cuda-modules/packages/cccl/package.nix
index 7ea73f06c289..b9d403e08841 100644
--- a/pkgs/development/cuda-modules/packages/cccl/package.nix
+++ b/pkgs/development/cuda-modules/packages/cccl/package.nix
@@ -62,6 +62,8 @@ backendStdenv.mkDerivation (finalAttrs: {
     ln -sv . "$out/include/cccl"
   '';
 
+  passthru.tests.export = callPackage ./tests/export.nix { cccl = finalAttrs.finalPackage; };
+
   meta = {
     description = "Building blocks that make it easier to write safe and efficient CUDA C++ code";
     longDescription = ''
diff --git a/pkgs/development/cuda-modules/packages/cccl/tests/export.nix b/pkgs/development/cuda-modules/packages/cccl/tests/export.nix
new file mode 100644
index 000000000000..ec96078d692b
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/cccl/tests/export.nix
@@ -0,0 +1,56 @@
+{
+  backendStdenv,
+  cccl,
+  cmake,
+}:
+# Runs upstream's test of the installed CMake packages: each package must be found with find_package, and its version
+# must match the version macro in its headers.
+backendStdenv.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  name = "${cccl.name}-export-test";
+
+  inherit (cccl) src;
+
+  sourceRoot = "${cccl.src.name}/test/cmake/test_export";
+
+  nativeBuildInputs = [ cmake ];
+
+  dontConfigure = true;
+
+  packagesToFind = [
+    "CCCL DEFAULT"
+    "CCCL Thrust"
+    "CCCL CUB"
+    "CCCL libcudacxx"
+    "NATIVE Thrust"
+    "NATIVE CUB"
+    "NATIVE libcudacxx"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    for packageToFind in "''${packagesToFind[@]}"; do
+      read -r packageType components <<<"$packageToFind"
+      nixLog "finding $components through the $packageType package"
+      buildDir="build-$packageType-$components"
+      cmake -S . -B "$buildDir" \
+        -DCCCL_ROOT=${cccl} \
+        -DROOT_TYPE=INSTALL \
+        -DPACKAGE_TYPE="$packageType" \
+        -DCOMPONENTS="$components"
+      cmake --build "$buildDir"
+      ctest --test-dir "$buildDir" --output-on-failure
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    touch "$out"
+    runHook postInstall
+  '';
+}
