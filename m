From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.tblgen: Prepare for lldb-tblgen and make target overridable to avoid causing mass rebuilds in the future
Date: Fri, 15 May 2026 23:25:33 +0000
Message-ID: <520654.patch.f45defc509f3@nixpkgs.nixlore.dev>
In-Reply-To: <520654@nixpkgs.nixlore.dev>
References: <520654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520654/commits/f45defc509f3420b0635c5affaae6c270a882971
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/tblgen.nix          | 99 ++++++++++++-------
 1 file changed, 64 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 5153ad54764b..c3a5b7ac4c32 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -14,6 +14,16 @@
   stdenv,
   version,
   clangPatches,
+  # List of tablegen targets.
+  targets ? [
+    "clang-tblgen"
+    "clang-tidy-confusable-chars-gen"
+    "llvm-tblgen"
+    "mlir-tblgen"
+  ]
+  ++ lib.optionals (lib.versionOlder release_version "20") [
+    "clang-pseudo-gen" # Removed in LLVM 20 @ ed8f78827895050442f544edef2933a60d4a7935.
+  ],
 }:
 
 let
@@ -34,33 +44,57 @@ let
   # don't need a native LLVM, only a native copy of the tools which run at
   # build time. This is only tablegen and related tooling, which are cheap
   # to build.
+  inherit (lib)
+    concatMap
+    concatStringsSep
+    naturalSort
+    subtractLists
+    unique
+    ;
+
   pname = "llvm-tblgen";
 
+  targetsSorted = naturalSort targets;
+
+  requiredProjectsPerTarget = {
+    "clang-tblgen" = [ "clang" ];
+    "lldb-tblgen" = [
+      "clang"
+      "lldb"
+    ];
+    "llvm-tblgen" = [ "llvm" ];
+    "mlir-tblgen" = [ "mlir" ];
+    "clang-pseudo-gen" = [
+      "clang"
+      "clang-tools-extra"
+    ];
+    "clang-tidy-confusable-chars-gen" = [
+      "clang"
+      "clang-tools-extra"
+    ];
+  };
+
+  projects = unique (naturalSort (concatMap (t: requiredProjectsPerTarget."${t}") targetsSorted));
+
   src' =
     if monorepoSrc != null then
+      let
+        requiredDirs = [
+          "cmake"
+          "third-party"
+          "llvm"
+        ];
+        sourcePaths = concatStringsSep " " (
+          map (p: "${monorepoSrc}/${p}") (requiredDirs ++ (subtractLists requiredDirs projects))
+        );
+      in
       runCommand "${pname}-src-${version}" { } ''
         mkdir -p "$out"
-        cp -r ${monorepoSrc}/cmake "$out"
-        cp -r ${monorepoSrc}/third-party "$out"
-        cp -r ${monorepoSrc}/llvm "$out"
-        cp -r ${monorepoSrc}/clang "$out"
-        cp -r ${monorepoSrc}/clang-tools-extra "$out"
-        cp -r ${monorepoSrc}/mlir "$out"
+        cp -r -t "$out" ${sourcePaths}
       ''
     else
       src;
 
-  # List of tablegen targets.
-  targets = [
-    "clang-tblgen"
-    "llvm-tblgen"
-    "clang-tidy-confusable-chars-gen"
-    "mlir-tblgen"
-  ]
-  ++ lib.optionals (lib.versionOlder release_version "20") [
-    "clang-pseudo-gen" # Removed in LLVM 20 @ ed8f78827895050442f544edef2933a60d4a7935.
-  ];
-
   self = stdenv.mkDerivation (finalAttrs: {
     inherit pname version patches;
 
@@ -70,14 +104,16 @@ let
     __structuredAttrs = true;
 
     postPatch = ''
-      (
-        cd ../clang
-        chmod u+rwX -R .
-        for p in ${toString clangPatches}
-        do
-          patch -p1 < $p
-        done
-      )
+      if [ -d ../clang ]; then
+        (
+          cd ../clang
+          chmod u+rwX -R .
+          for p in ${toString clangPatches}
+          do
+            patch -p1 < $p
+          done
+        )
+      fi
     '';
 
     nativeBuildInputs = [
@@ -92,20 +128,13 @@ let
 
     cmakeFlags = [
       # Projects with tablegen-like tools.
-      "-DLLVM_ENABLE_PROJECTS=${
-        lib.concatStringsSep ";" [
-          "llvm"
-          "clang"
-          "clang-tools-extra"
-          "mlir"
-        ]
-      }"
+      "-DLLVM_ENABLE_PROJECTS=${concatStringsSep ";" projects}"
     ]
     ++ devExtraCmakeFlags;
 
-    ninjaFlags = targets;
+    ninjaFlags = finalAttrs.targets;
 
-    inherit targets;
+    targets = targetsSorted;
 
     installPhase = ''
       mkdir -p $out/bin
