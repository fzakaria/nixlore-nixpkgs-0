From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/36] llvmPackages.openmp: build via runtimes entry point for LLVM >= 23
Date: Wed, 14 Oct 2026 04:43:49 +0000
Message-ID: <573885.patch.6a0b03d06e4e@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/6a0b03d06e4e92b1eaaf0068c6e469a65536cfc9
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 23 removed the legacy standalone OpenMP build (cmake <llvm>/openmp
now FATAL_ERRORs). Build OpenMP through the runtimes entry point
(cmake <llvm>/runtimes -DLLVM_ENABLE_RUNTIMES=openmp) for release_version
>= 23, keeping the standalone layout for older LLVMs. Needed by the
ROCm 10 (LLVM 24) toolchain.

The runtimes-only attributes are added with lib.optionalAttrs so that the
derivations of older LLVMs are unchanged (an unconditional empty
preConfigure would re-key llvmPackages.openmp on every platform).

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../compilers/llvm/common/openmp/default.nix  | 226 +++++++++++-------
 1 file changed, 134 insertions(+), 92 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 2601e294fccf..a1b6d44013c3 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -24,98 +24,140 @@
 
 assert lib.assertMsg (ompdGdbSupport -> ompdSupport) "OMPD GDB support requires OMPD support!";
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "openmp";
-  inherit version;
-
-  src =
-    if monorepoSrc != null then
-      runCommand "openmp-src-${version}"
-        {
-          inherit (monorepoSrc) passthru;
-          strictDeps = true;
-          __structuredAttrs = true;
-        }
-        ''
-          mkdir -p "$out"
-          cp -r ${monorepoSrc}/cmake "$out"
-          cp -r ${monorepoSrc}/openmp "$out"
-        ''
-    else
-      src;
-
-  sourceRoot = "${finalAttrs.src.name}/openmp";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  patches =
-    lib.optional (lib.versionOlder release_version "19") (getVersionFile "openmp/fix-find-tool.patch")
-    ++ [
-      (getVersionFile "openmp/run-lit-directly.patch")
+let
+  # LLVM 23 removed the legacy standalone OpenMP build (cmake <llvm>/openmp now
+  # aborts with a FATAL_ERROR). OpenMP must be built through the runtimes entry
+  # point (cmake <llvm>/runtimes -DLLVM_ENABLE_RUNTIMES=openmp), which supplies
+  # the project() call and the LLVM cmake modules. Older LLVMs keep the
+  # standalone layout.
+  useRuntimesBuild = lib.versionAtLeast release_version "23";
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  {
+    pname = "openmp";
+    inherit version;
+
+    src =
+      if monorepoSrc != null then
+        runCommand "openmp-src-${version}"
+          {
+            inherit (monorepoSrc) passthru;
+            strictDeps = true;
+            __structuredAttrs = true;
+          }
+          (
+            if useRuntimesBuild then
+              ''
+                mkdir -p "$out/llvm"
+                cp -r ${monorepoSrc}/cmake "$out"
+                cp -r ${monorepoSrc}/runtimes "$out"
+                cp -r ${monorepoSrc}/openmp "$out"
+                cp -r ${monorepoSrc}/llvm/cmake "$out/llvm/"
+                # openmp/runtime/unittests unconditionally pulls in gtest from
+                # ../third-party/unittest, so it must be present even with tests off.
+                cp -r ${monorepoSrc}/third-party "$out"
+              ''
+            else
+              ''
+                mkdir -p "$out"
+                cp -r ${monorepoSrc}/cmake "$out"
+                cp -r ${monorepoSrc}/openmp "$out"
+              ''
+          )
+      else
+        src;
+
+    sourceRoot = "${finalAttrs.src.name}/${if useRuntimesBuild then "runtimes" else "openmp"}";
+
+    outputs = [
+      "out"
+      "dev"
     ];
 
-  nativeBuildInputs = [
-    cmake
-    python3
-    perl
-    ninja
-    pkg-config
-    lit
-  ];
-
-  propagatedNativeBuildInputs = [
-    checkPhaseThreadLimitHook
-  ];
-
-  buildInputs = [
-    llvm
-  ]
-  ++ lib.optionals (ompdSupport && ompdGdbSupport) [
-    python3
-  ];
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "LIBOMP_ENABLE_SHARED" (
-      !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries
-    ))
-    (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
-    (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)
-    (lib.cmakeFeature "CLANG_TOOL" "${clang-unwrapped}/bin/clang")
-    (lib.cmakeFeature "OPT_TOOL" "${llvm}/bin/opt")
-    (lib.cmakeFeature "LINK_TOOL" "${llvm}/bin/llvm-link")
-  ]
-  ++ devExtraCmakeFlags;
-
-  doCheck = false;
-
-  checkTarget = "check-openmp";
-
-  preCheck = ''
-    patchShebangs ../tools/archer/tests/deflake.bash
-  '';
-
-  __structuredAttrs = true;
-
-  meta = llvm_meta // {
-    homepage = "https://openmp.llvm.org/";
-    description = "Support for the OpenMP language";
-    longDescription = ''
-      The OpenMP subproject of LLVM contains the components required to build an
-      executable OpenMP program that are outside the compiler itself.
-      Contains the code for the runtime library against which code compiled by
-      "clang -fopenmp" must be linked before it can run and the library that
-      supports offload to target devices.
-    '';
-    # "All of the code is dual licensed under the MIT license and the UIUC
-    # License (a BSD-like license)":
-    license = with lib.licenses; [
-      mit
-      ncsa
+    patches =
+      lib.optional (lib.versionOlder release_version "19") (getVersionFile "openmp/fix-find-tool.patch")
+      ++ [
+        (getVersionFile "openmp/run-lit-directly.patch")
+      ];
+
+    nativeBuildInputs = [
+      cmake
+      python3
+      perl
+      ninja
+      pkg-config
+      lit
+    ];
+
+    propagatedNativeBuildInputs = [
+      checkPhaseThreadLimitHook
+    ];
+
+    buildInputs = [
+      llvm
+    ]
+    ++ lib.optionals (ompdSupport && ompdGdbSupport) [
+      python3
     ];
-  };
-})
+
+    strictDeps = true;
+
+    cmakeFlags = [
+      (lib.cmakeBool "LIBOMP_ENABLE_SHARED" (
+        !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries
+      ))
+      (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
+      (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)
+      (lib.cmakeFeature "CLANG_TOOL" "${clang-unwrapped}/bin/clang")
+      (lib.cmakeFeature "OPT_TOOL" "${llvm}/bin/opt")
+      (lib.cmakeFeature "LINK_TOOL" "${llvm}/bin/llvm-link")
+    ]
+    ++ lib.optionals useRuntimesBuild [
+      # Build through the runtimes entry point (see useRuntimesBuild above).
+      (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "openmp")
+      # We disable tests (doCheck = false); avoid pulling in third-party/unittest,
+      # which the trimmed source tree does not contain.
+      (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
+    ]
+    ++ devExtraCmakeFlags;
+
+    doCheck = false;
+
+    checkTarget = "check-openmp";
+
+    preCheck = ''
+      patchShebangs ../tools/archer/tests/deflake.bash
+    '';
+
+    __structuredAttrs = true;
+
+    meta = llvm_meta // {
+      homepage = "https://openmp.llvm.org/";
+      description = "Support for the OpenMP language";
+      longDescription = ''
+        The OpenMP subproject of LLVM contains the components required to build an
+        executable OpenMP program that are outside the compiler itself.
+        Contains the code for the runtime library against which code compiled by
+        "clang -fopenmp" must be linked before it can run and the library that
+        supports offload to target devices.
+      '';
+      # "All of the code is dual licensed under the MIT license and the UIUC
+      # License (a BSD-like license)":
+      license = with lib.licenses; [
+        mit
+        ncsa
+      ];
+    };
+  }
+  # Kept conditional so that derivations for older LLVMs stay unchanged.
+  // lib.optionalAttrs useRuntimesBuild {
+    # The runtimes build writes generated headers (omp.h, ...) back into the
+    # openmp/ source tree, which is a sibling of sourceRoot and therefore left
+    # read-only by unpackPhase (only sourceRoot gets `chmod u+w`). Make the whole
+    # checkout writable.
+    preConfigure = ''
+      chmod -R u+w ..
+    '';
+  }
+)
