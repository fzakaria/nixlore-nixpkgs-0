From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages.*: enable strictDeps, structuredAttrs for monorepoSrc
Date: Mon, 31 Aug 2026 17:32:43 +0000
Message-ID: <558480.patch.2ae2d65a06f7@nixpkgs.nixlore.dev>
In-Reply-To: <558480@nixpkgs.nixlore.dev>
References: <558480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558480/commits/2ae2d65a06f7e29998569b56fc7a9a65a39ad34a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/bolt/default.nix     | 6 +++++-
 pkgs/development/compilers/llvm/common/clang/default.nix    | 6 +++++-
 .../compilers/llvm/common/compiler-rt/default.nix           | 6 +++++-
 pkgs/development/compilers/llvm/common/flang-rt/default.nix | 2 ++
 pkgs/development/compilers/llvm/common/flang/default.nix    | 2 ++
 pkgs/development/compilers/llvm/common/libc/default.nix     | 5 ++++-
 pkgs/development/compilers/llvm/common/libcxx/default.nix   | 6 +++++-
 .../development/compilers/llvm/common/libunwind/default.nix | 6 +++++-
 pkgs/development/compilers/llvm/common/lld/default.nix      | 6 +++++-
 pkgs/development/compilers/llvm/common/lldb/default.nix     | 6 +++++-
 pkgs/development/compilers/llvm/common/llvm/default.nix     | 6 +++++-
 pkgs/development/compilers/llvm/common/mlir/default.nix     | 6 +++++-
 pkgs/development/compilers/llvm/common/openmp/default.nix   | 6 +++++-
 pkgs/development/compilers/llvm/common/tblgen.nix           | 5 ++++-
 14 files changed, 62 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
index 989f849ef2fb..3533e29a01b2 100644
--- a/pkgs/development/compilers/llvm/common/bolt/default.nix
+++ b/pkgs/development/compilers/llvm/common/bolt/default.nix
@@ -23,7 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   # Blank llvm dir just so relative path works
-  src = runCommand "bolt-src-${finalAttrs.version}" { inherit (monorepoSrc) passthru; } ''
+  src = runCommand "bolt-src-${finalAttrs.version}" {
+    inherit (monorepoSrc) passthru;
+    strictDeps = true;
+    __structuredAttrs = true;
+  } ''
     mkdir $out
     cp -r ${monorepoSrc}/cmake "$out"
     cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 33f8921cecf7..1dedd665257f 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -32,7 +32,11 @@ stdenv.mkDerivation (
 
     src =
       if monorepoSrc != null then
-        runCommand "clang-src-${version}" { inherit (monorepoSrc) passthru; } ''
+        runCommand "clang-src-${version}" {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        } ''
           mkdir -p "$out"
           cp -r ${monorepoSrc}/cmake "$out"
           cp -r ${monorepoSrc}/clang "$out"
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index e59a6c6e2f6d..f84e8fc15afb 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -67,7 +67,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "compiler-rt-src-${version}" { inherit (monorepoSrc) passthru; } (
+      runCommand "compiler-rt-src-${version}" {
+        inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
+      } (
         ''
           mkdir -p "$out"
           cp -r ${monorepoSrc}/cmake "$out"
diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
index 9eb90eb8aed5..131f0c79ca0d 100644
--- a/pkgs/development/compilers/llvm/common/flang-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     runCommand "${finalAttrs.pname}-src-${version}"
       {
         inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
       }
       ''
         mkdir -p "$out"
diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
index aa3159062ec2..de0c4d9cd1d8 100644
--- a/pkgs/development/compilers/llvm/common/flang/default.nix
+++ b/pkgs/development/compilers/llvm/common/flang/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     runCommand "${finalAttrs.pname}-src-${finalAttrs.version}"
       {
         inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
       }
       ''
         mkdir -p "$out"
diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index c6e29c5a4ed3..6c71e36259c4 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -18,7 +18,10 @@
 let
   pname = "libc";
 
-  src' = runCommand "${pname}-src-${version}" { } (
+  src' = runCommand "${pname}-src-${version}" {
+    strictDeps = true;
+    __structuredAttrs = true;
+  } (
     ''
       mkdir -p "$out"
       cp -r ${monorepoSrc}/cmake "$out"
diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 995cedbcc98c..b71ba3030a21 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -112,7 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "libcxx-src-${version}" { inherit (monorepoSrc) passthru; } (
+      runCommand "libcxx-src-${version}" {
+        inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
+      } (
         ''
           mkdir -p "$out/llvm"
           cp -r ${monorepoSrc}/cmake "$out"
diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 67ac750a231e..4edb98094132 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -23,7 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "libunwind-src-${version}" { inherit (monorepoSrc) passthru; } ''
+      runCommand "libunwind-src-${version}" {
+        inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
+      } ''
         mkdir -p "$out"
         cp -r ${monorepoSrc}/cmake "$out"
         cp -r ${monorepoSrc}/libunwind "$out"
diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index 99771eb23e33..965013959043 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -22,7 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "lld-src-${version}" { inherit (monorepoSrc) passthru; } ''
+      runCommand "lld-src-${version}" {
+        inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
+      } ''
         mkdir -p "$out"
         cp -r ${monorepoSrc}/cmake "$out"
         cp -r ${monorepoSrc}/lld "$out"
diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 26c56ad96d78..28025506a82e 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -46,7 +46,11 @@ stdenv.mkDerivation (
 
     src =
       if monorepoSrc != null then
-        runCommand "lldb-src-${version}" { inherit (monorepoSrc) passthru; } (
+        runCommand "lldb-src-${version}" {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        } (
           ''
             mkdir -p "$out"
             cp -r ${monorepoSrc}/cmake "$out"
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index d928a2f3de7d..c3d1687369ee 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -87,7 +87,11 @@ stdenv.mkDerivation (
 
     src =
       if monorepoSrc != null then
-        runCommand "llvm-src-${version}" { inherit (monorepoSrc) passthru; } (
+        runCommand "llvm-src-${version}" {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        } (
           ''
             mkdir -p "$out"
             cp -r ${monorepoSrc}/llvm "$out"
diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
index c9a71d6c6f31..5bff0b33f427 100644
--- a/pkgs/development/compilers/llvm/common/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/common/mlir/default.nix
@@ -26,7 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     && (!stdenv.hostPlatform.isMusl);
 
   # Blank llvm dir just so relative path works
-  src = runCommand "${finalAttrs.pname}-src-${version}" { inherit (monorepoSrc) passthru; } ''
+  src = runCommand "${finalAttrs.pname}-src-${version}" {
+    inherit (monorepoSrc) passthru;
+    strictDeps = true;
+    __structuredAttrs = true;
+  } ''
     mkdir -p "$out"
     cp -r ${monorepoSrc}/cmake "$out"
     cp -r ${monorepoSrc}/mlir "$out"
diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index f2753cdfd61a..bc3aaea5aa10 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -30,7 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "openmp-src-${version}" { inherit (monorepoSrc) passthru; } ''
+      runCommand "openmp-src-${version}" {
+        inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
+      } ''
         mkdir -p "$out"
         cp -r ${monorepoSrc}/cmake "$out"
         cp -r ${monorepoSrc}/openmp "$out"
diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index b59bc87b2c88..6b2c20b3b447 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -38,7 +38,10 @@ let
 
   src' =
     if monorepoSrc != null then
-      runCommand "${pname}-src-${version}" { } (
+      runCommand "${pname}-src-${version}" {
+        strictDeps = true;
+        __structuredAttrs = true;
+      } (
         ''
           mkdir -p "$out"
           cp -r ${monorepoSrc}/cmake "$out"
