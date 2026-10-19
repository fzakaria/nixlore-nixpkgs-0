From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23.openmp: fix build to work with llvm 23 build changes
Date: Mon, 19 Oct 2026 10:52:27 +0000
Message-ID: <575951.patch.ca375b111a07@nixpkgs.nixlore.dev>
In-Reply-To: <575951@nixpkgs.nixlore.dev>
References: <575951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575951/commits/ca375b111a0785221584a4d582a6ee2e580bf534
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/openmp/default.nix  | 35 +++++++++++++++----
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 2601e294fccf..640d3d5a5bad 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -24,6 +24,10 @@
 
 assert lib.assertMsg (ompdGdbSupport -> ompdSupport) "OMPD GDB support requires OMPD support!";
 
+let
+  # LLVM 23 removed building openmp from /openmp, new entry is through /runtimes
+  useRuntimesBuild = lib.versionAtLeast release_version "23";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmp";
   inherit version;
@@ -36,15 +40,31 @@ stdenv.mkDerivation (finalAttrs: {
           strictDeps = true;
           __structuredAttrs = true;
         }
-        ''
-          mkdir -p "$out"
-          cp -r ${monorepoSrc}/cmake "$out"
-          cp -r ${monorepoSrc}/openmp "$out"
-        ''
+        (
+          if useRuntimesBuild then
+            ''
+              mkdir -p "$out/llvm"
+              cp -r ${monorepoSrc}/cmake "$out"
+              cp -r ${monorepoSrc}/runtimes "$out"
+              cp -r ${monorepoSrc}/openmp "$out"
+              cp -r ${monorepoSrc}/llvm/cmake "$out/llvm/"
+              cp -r ${monorepoSrc}/llvm/utils "$out/llvm/"
+
+              # openmp/runtime/unittests unconditionally pulls in gtest from
+              # ../third-party/unittest, so it must be present even with tests off.
+              cp -r ${monorepoSrc}/third-party "$out"
+            ''
+          else
+            ''
+              mkdir -p "$out"
+              cp -r ${monorepoSrc}/cmake "$out"
+              cp -r ${monorepoSrc}/openmp "$out"
+            ''
+        )
     else
       src;
 
-  sourceRoot = "${finalAttrs.src.name}/openmp";
+  sourceRoot = "${finalAttrs.src.name}/${if useRuntimesBuild then "runtimes" else "openmp"}";
 
   outputs = [
     "out"
@@ -89,6 +109,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "OPT_TOOL" "${llvm}/bin/opt")
     (lib.cmakeFeature "LINK_TOOL" "${llvm}/bin/llvm-link")
   ]
+  ++ lib.optionals useRuntimesBuild [
+    (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "openmp")
+  ]
   ++ devExtraCmakeFlags;
 
   doCheck = false;
