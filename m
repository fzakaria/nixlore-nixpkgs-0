From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rocmPackages.rocblas: split benchmark and test outputs
Date: Wed, 05 Nov 2025 03:44:14 +0000
Message-ID: <458711.patch.5015e4b4468e@nixpkgs.nixlore.dev>
In-Reply-To: <458711@nixpkgs.nixlore.dev>
References: <458711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458711/commits/5015e4b4468e63846ac14e9938f866d6c34c58e4
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocm-modules/6/rocblas/default.nix        | 30 +++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index ffaac106de35..37c303eca46f 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -26,8 +26,8 @@
   pkg-config,
   removeReferencesTo,
   buildTensile ? true,
-  buildTests ? false,
-  buildBenchmarks ? false,
+  buildTests ? true,
+  buildBenchmarks ? true,
   tensileSepArch ? true,
   tensileLazyLib ? true,
   withHipBlasLt ? true,
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FCzo/BOk4xLEFkdOdqcCXh4a9t3/OIIBEy8oz6oOMWg=";
   };
 
+  outputs = [ "out" ] ++ lib.optional buildBenchmarks "benchmark" ++ lib.optional buildTests "test";
+
   nativeBuildInputs = [
     cmake
     # no ninja, it buffers console output and nix times out long periods of no output
@@ -78,10 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.msgpack
     python3Packages.zstandard
   ]
-  ++ lib.optionals buildTests [
-    gtest
-  ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
+    gtest
     gfortran
     rocm-smi
   ]
@@ -155,14 +155,26 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       remove-references-to -t ${tensile} \
         "$out/lib/librocblas.so."*
+    ''
+    + lib.optionalString buildBenchmarks ''
+      moveToOutput "bin/*-tune" "$benchmark"
+      moveToOutput "bin/*-bench" "$benchmark"
+      moveToOutput "bin/*example*" "$benchmark"
+      cp "$out/bin/"*.{yaml,txt} "$benchmark/bin"
+    ''
+    + lib.optionalString buildTests ''
+      moveToOutput "bin/*test*" "$test"
+      cp "$out/bin/"*.{yaml,txt} "$test/bin"
+    ''
+    + ''
+      if [ -d $out/bin ]; then
+        rm $out/bin/*.{yaml,txt} || true
+        rmdir $out/bin
+      fi
     '';
 
   passthru = {
     amdgpu_targets = gpuTargets';
-    tests.rocblas-tests = finalAttrs.finalPackage.override {
-      buildBenchmarks = true;
-      buildTests = true;
-    };
     updateScript = rocmUpdateScript {
       name = finalAttrs.pname;
       inherit (finalAttrs.src) owner;
