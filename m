From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages.*: nixfmt
Date: Mon, 31 Aug 2026 17:32:44 +0000
Message-ID: <558480.patch.03222ac047e9@nixpkgs.nixlore.dev>
In-Reply-To: <558480@nixpkgs.nixlore.dev>
References: <558480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558480/commits/03222ac047e95b9d673ff9068133da11caf5beb4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Separate commit for easier reviewing
---
 .../compilers/llvm/common/bolt/default.nix    | 31 ++++++------
 .../compilers/llvm/common/clang/default.nix   | 22 +++++----
 .../llvm/common/compiler-rt/default.nix       | 36 +++++++-------
 .../compilers/llvm/common/libc/default.nix    | 35 +++++++-------
 .../compilers/llvm/common/libcxx/default.nix  | 48 ++++++++++---------
 .../llvm/common/libunwind/default.nix         | 34 ++++++-------
 .../compilers/llvm/common/lld/default.nix     | 26 +++++-----
 .../compilers/llvm/common/lldb/default.nix    | 32 +++++++------
 .../compilers/llvm/common/llvm/default.nix    | 40 ++++++++--------
 .../compilers/llvm/common/mlir/default.nix    | 25 +++++-----
 .../compilers/llvm/common/openmp/default.nix  | 20 ++++----
 .../compilers/llvm/common/tblgen.nix          | 36 +++++++-------
 12 files changed, 206 insertions(+), 179 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
index 3533e29a01b2..ef72b2e85e51 100644
--- a/pkgs/development/compilers/llvm/common/bolt/default.nix
+++ b/pkgs/development/compilers/llvm/common/bolt/default.nix
@@ -23,20 +23,23 @@ stdenv.mkDerivation (finalAttrs: {
   inherit version;
 
   # Blank llvm dir just so relative path works
-  src = runCommand "bolt-src-${finalAttrs.version}" {
-    inherit (monorepoSrc) passthru;
-    strictDeps = true;
-    __structuredAttrs = true;
-  } ''
-    mkdir $out
-    cp -r ${monorepoSrc}/cmake "$out"
-    cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
-    cp -r ${monorepoSrc}/third-party "$out"
-
-    # BOLT re-runs tablegen against LLVM sources, so needs them available.
-    cp -r ${monorepoSrc}/llvm/ "$out"
-    chmod -R +w $out/llvm
-  '';
+  src =
+    runCommand "bolt-src-${finalAttrs.version}"
+      {
+        inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir $out
+        cp -r ${monorepoSrc}/cmake "$out"
+        cp -r ${monorepoSrc}/${finalAttrs.pname} "$out"
+        cp -r ${monorepoSrc}/third-party "$out"
+
+        # BOLT re-runs tablegen against LLVM sources, so needs them available.
+        cp -r ${monorepoSrc}/llvm/ "$out"
+        chmod -R +w $out/llvm
+      '';
 
   sourceRoot = "${finalAttrs.src.name}/bolt";
 
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 1dedd665257f..dce11c11eb5a 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -32,16 +32,18 @@ stdenv.mkDerivation (
 
     src =
       if monorepoSrc != null then
-        runCommand "clang-src-${version}" {
-          inherit (monorepoSrc) passthru;
-          strictDeps = true;
-          __structuredAttrs = true;
-        } ''
-          mkdir -p "$out"
-          cp -r ${monorepoSrc}/cmake "$out"
-          cp -r ${monorepoSrc}/clang "$out"
-          ${lib.optionalString enableClangToolsExtra "cp -r ${monorepoSrc}/clang-tools-extra \"$out\""}
-        ''
+        runCommand "clang-src-${version}"
+          {
+            inherit (monorepoSrc) passthru;
+            strictDeps = true;
+            __structuredAttrs = true;
+          }
+          ''
+            mkdir -p "$out"
+            cp -r ${monorepoSrc}/cmake "$out"
+            cp -r ${monorepoSrc}/clang "$out"
+            ${lib.optionalString enableClangToolsExtra "cp -r ${monorepoSrc}/clang-tools-extra \"$out\""}
+          ''
       else
         src;
 
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index f84e8fc15afb..e04c667ff0ca 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -67,23 +67,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "compiler-rt-src-${version}" {
-        inherit (monorepoSrc) passthru;
-        strictDeps = true;
-        __structuredAttrs = true;
-      } (
-        ''
-          mkdir -p "$out"
-          cp -r ${monorepoSrc}/cmake "$out"
-        ''
-        + lib.optionalString (lib.versionAtLeast release_version "21") ''
-          cp -r ${monorepoSrc}/third-party "$out"
-        ''
-        + ''
-          cp -r ${monorepoSrc}/compiler-rt "$out"
-          cp -r ${monorepoSrc}/llvm "$out"
-        ''
-      )
+      runCommand "compiler-rt-src-${version}"
+        {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        (
+          ''
+            mkdir -p "$out"
+            cp -r ${monorepoSrc}/cmake "$out"
+          ''
+          + lib.optionalString (lib.versionAtLeast release_version "21") ''
+            cp -r ${monorepoSrc}/third-party "$out"
+          ''
+          + ''
+            cp -r ${monorepoSrc}/compiler-rt "$out"
+            cp -r ${monorepoSrc}/llvm "$out"
+          ''
+        )
     else
       src;
 
diff --git a/pkgs/development/compilers/llvm/common/libc/default.nix b/pkgs/development/compilers/llvm/common/libc/default.nix
index 6c71e36259c4..462ad355317e 100644
--- a/pkgs/development/compilers/llvm/common/libc/default.nix
+++ b/pkgs/development/compilers/llvm/common/libc/default.nix
@@ -18,22 +18,25 @@
 let
   pname = "libc";
 
-  src' = runCommand "${pname}-src-${version}" {
-    strictDeps = true;
-    __structuredAttrs = true;
-  } (
-    ''
-      mkdir -p "$out"
-      cp -r ${monorepoSrc}/cmake "$out"
-      cp -r ${monorepoSrc}/runtimes "$out"
-      cp -r ${monorepoSrc}/llvm "$out"
-      cp -r ${monorepoSrc}/compiler-rt "$out"
-      cp -r ${monorepoSrc}/${pname} "$out"
-    ''
-    + lib.optionalString (lib.versionAtLeast release_version "21") ''
-      cp -r ${monorepoSrc}/third-party "$out"
-    ''
-  );
+  src' =
+    runCommand "${pname}-src-${version}"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      (
+        ''
+          mkdir -p "$out"
+          cp -r ${monorepoSrc}/cmake "$out"
+          cp -r ${monorepoSrc}/runtimes "$out"
+          cp -r ${monorepoSrc}/llvm "$out"
+          cp -r ${monorepoSrc}/compiler-rt "$out"
+          cp -r ${monorepoSrc}/${pname} "$out"
+        ''
+        + lib.optionalString (lib.versionAtLeast release_version "21") ''
+          cp -r ${monorepoSrc}/third-party "$out"
+        ''
+      );
 
   needHdrGen = isFullBuild || lib.versionAtLeast release_version "22";
 in
diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index b71ba3030a21..0273026d0e81 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -112,29 +112,31 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "libcxx-src-${version}" {
-        inherit (monorepoSrc) passthru;
-        strictDeps = true;
-        __structuredAttrs = true;
-      } (
-        ''
-          mkdir -p "$out/llvm"
-          cp -r ${monorepoSrc}/cmake "$out"
-          cp -r ${monorepoSrc}/libcxx "$out"
-          cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
-          cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
-          cp -r ${monorepoSrc}/third-party "$out"
-        ''
-        + (lib.optionalString (lib.versionAtLeast release_version "20") ''
-          cp -r ${monorepoSrc}/libc "$out"
-        '')
-        + ''
-          cp -r ${monorepoSrc}/runtimes "$out"
-        ''
-        + (lib.optionalString (cxxabi == null) ''
-          cp -r ${monorepoSrc}/libcxxabi "$out"
-        '')
-      )
+      runCommand "libcxx-src-${version}"
+        {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        (
+          ''
+            mkdir -p "$out/llvm"
+            cp -r ${monorepoSrc}/cmake "$out"
+            cp -r ${monorepoSrc}/libcxx "$out"
+            cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
+            cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
+            cp -r ${monorepoSrc}/third-party "$out"
+          ''
+          + (lib.optionalString (lib.versionAtLeast release_version "20") ''
+            cp -r ${monorepoSrc}/libc "$out"
+          '')
+          + ''
+            cp -r ${monorepoSrc}/runtimes "$out"
+          ''
+          + (lib.optionalString (cxxabi == null) ''
+            cp -r ${monorepoSrc}/libcxxabi "$out"
+          '')
+        )
     else
       src;
 
diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 4edb98094132..e4c1ee1c3c9b 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -23,22 +23,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "libunwind-src-${version}" {
-        inherit (monorepoSrc) passthru;
-        strictDeps = true;
-        __structuredAttrs = true;
-      } ''
-        mkdir -p "$out"
-        cp -r ${monorepoSrc}/cmake "$out"
-        cp -r ${monorepoSrc}/libunwind "$out"
-        mkdir -p "$out/libcxx"
-        cp -r ${monorepoSrc}/libcxx/cmake "$out/libcxx"
-        cp -r ${monorepoSrc}/libcxx/utils "$out/libcxx"
-        mkdir -p "$out/llvm"
-        cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
-        cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
-        cp -r ${monorepoSrc}/runtimes "$out"
-      ''
+      runCommand "libunwind-src-${version}"
+        {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        ''
+          mkdir -p "$out"
+          cp -r ${monorepoSrc}/cmake "$out"
+          cp -r ${monorepoSrc}/libunwind "$out"
+          mkdir -p "$out/libcxx"
+          cp -r ${monorepoSrc}/libcxx/cmake "$out/libcxx"
+          cp -r ${monorepoSrc}/libcxx/utils "$out/libcxx"
+          mkdir -p "$out/llvm"
+          cp -r ${monorepoSrc}/llvm/cmake "$out/llvm"
+          cp -r ${monorepoSrc}/llvm/utils "$out/llvm"
+          cp -r ${monorepoSrc}/runtimes "$out"
+        ''
     else
       src;
 
diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index 965013959043..b4b9cbabd40e 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -22,18 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "lld-src-${version}" {
-        inherit (monorepoSrc) passthru;
-        strictDeps = true;
-        __structuredAttrs = true;
-      } ''
-        mkdir -p "$out"
-        cp -r ${monorepoSrc}/cmake "$out"
-        cp -r ${monorepoSrc}/lld "$out"
-        mkdir -p "$out/libunwind"
-        cp -r ${monorepoSrc}/libunwind/include "$out/libunwind"
-        mkdir -p "$out/llvm"
-      ''
+      runCommand "lld-src-${version}"
+        {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        ''
+          mkdir -p "$out"
+          cp -r ${monorepoSrc}/cmake "$out"
+          cp -r ${monorepoSrc}/lld "$out"
+          mkdir -p "$out/libunwind"
+          cp -r ${monorepoSrc}/libunwind/include "$out/libunwind"
+          mkdir -p "$out/llvm"
+        ''
     else
       src;
 
diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 28025506a82e..3b8865f98cd1 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -46,21 +46,23 @@ stdenv.mkDerivation (
 
     src =
       if monorepoSrc != null then
-        runCommand "lldb-src-${version}" {
-          inherit (monorepoSrc) passthru;
-          strictDeps = true;
-          __structuredAttrs = true;
-        } (
-          ''
-            mkdir -p "$out"
-            cp -r ${monorepoSrc}/cmake "$out"
-            cp -r ${monorepoSrc}/lldb "$out"
-          ''
-          + lib.optionalString (lib.versionAtLeast release_version "19" && enableManpages) ''
-            mkdir -p "$out/llvm"
-            cp -r ${monorepoSrc}/llvm/docs "$out/llvm/docs"
-          ''
-        )
+        runCommand "lldb-src-${version}"
+          {
+            inherit (monorepoSrc) passthru;
+            strictDeps = true;
+            __structuredAttrs = true;
+          }
+          (
+            ''
+              mkdir -p "$out"
+              cp -r ${monorepoSrc}/cmake "$out"
+              cp -r ${monorepoSrc}/lldb "$out"
+            ''
+            + lib.optionalString (lib.versionAtLeast release_version "19" && enableManpages) ''
+              mkdir -p "$out/llvm"
+              cp -r ${monorepoSrc}/llvm/docs "$out/llvm/docs"
+            ''
+          )
       else
         src;
 
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index c3d1687369ee..98e7132b32af 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -87,25 +87,27 @@ stdenv.mkDerivation (
 
     src =
       if monorepoSrc != null then
-        runCommand "llvm-src-${version}" {
-          inherit (monorepoSrc) passthru;
-          strictDeps = true;
-          __structuredAttrs = true;
-        } (
-          ''
-            mkdir -p "$out"
-            cp -r ${monorepoSrc}/llvm "$out"
-            cp -r ${monorepoSrc}/cmake "$out"
-            cp -r ${monorepoSrc}/third-party "$out"
-          ''
-          + lib.optionalString enablePolly ''
-            chmod u+w "$out/llvm/tools"
-            cp -r ${monorepoSrc}/polly "$out/llvm/tools"
-          ''
-          + lib.optionalString (lib.versionAtLeast release_version "21") ''
-            cp -r ${monorepoSrc}/libc "$out"
-          ''
-        )
+        runCommand "llvm-src-${version}"
+          {
+            inherit (monorepoSrc) passthru;
+            strictDeps = true;
+            __structuredAttrs = true;
+          }
+          (
+            ''
+              mkdir -p "$out"
+              cp -r ${monorepoSrc}/llvm "$out"
+              cp -r ${monorepoSrc}/cmake "$out"
+              cp -r ${monorepoSrc}/third-party "$out"
+            ''
+            + lib.optionalString enablePolly ''
+              chmod u+w "$out/llvm/tools"
+              cp -r ${monorepoSrc}/polly "$out/llvm/tools"
+            ''
+            + lib.optionalString (lib.versionAtLeast release_version "21") ''
+              cp -r ${monorepoSrc}/libc "$out"
+            ''
+          )
       else
         src;
 
diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
index 5bff0b33f427..83fb20a3f0d3 100644
--- a/pkgs/development/compilers/llvm/common/mlir/default.nix
+++ b/pkgs/development/compilers/llvm/common/mlir/default.nix
@@ -26,18 +26,21 @@ stdenv.mkDerivation (finalAttrs: {
     && (!stdenv.hostPlatform.isMusl);
 
   # Blank llvm dir just so relative path works
-  src = runCommand "${finalAttrs.pname}-src-${version}" {
-    inherit (monorepoSrc) passthru;
-    strictDeps = true;
-    __structuredAttrs = true;
-  } ''
-    mkdir -p "$out"
-    cp -r ${monorepoSrc}/cmake "$out"
-    cp -r ${monorepoSrc}/mlir "$out"
-    cp -r ${monorepoSrc}/third-party "$out/third-party"
+  src =
+    runCommand "${finalAttrs.pname}-src-${version}"
+      {
+        inherit (monorepoSrc) passthru;
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p "$out"
+        cp -r ${monorepoSrc}/cmake "$out"
+        cp -r ${monorepoSrc}/mlir "$out"
+        cp -r ${monorepoSrc}/third-party "$out/third-party"
 
-    mkdir -p "$out/llvm"
-  '';
+        mkdir -p "$out/llvm"
+      '';
 
   sourceRoot = "${finalAttrs.src.name}/mlir";
 
diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index bc3aaea5aa10..2601e294fccf 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -30,15 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   src =
     if monorepoSrc != null then
-      runCommand "openmp-src-${version}" {
-        inherit (monorepoSrc) passthru;
-        strictDeps = true;
-        __structuredAttrs = true;
-      } ''
-        mkdir -p "$out"
-        cp -r ${monorepoSrc}/cmake "$out"
-        cp -r ${monorepoSrc}/openmp "$out"
-      ''
+      runCommand "openmp-src-${version}"
+        {
+          inherit (monorepoSrc) passthru;
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        ''
+          mkdir -p "$out"
+          cp -r ${monorepoSrc}/cmake "$out"
+          cp -r ${monorepoSrc}/openmp "$out"
+        ''
     else
       src;
 
diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
index 6b2c20b3b447..3f35595491f1 100644
--- a/pkgs/development/compilers/llvm/common/tblgen.nix
+++ b/pkgs/development/compilers/llvm/common/tblgen.nix
@@ -38,23 +38,25 @@ let
 
   src' =
     if monorepoSrc != null then
-      runCommand "${pname}-src-${version}" {
-        strictDeps = true;
-        __structuredAttrs = true;
-      } (
-        ''
-          mkdir -p "$out"
-          cp -r ${monorepoSrc}/cmake "$out"
-          cp -r ${monorepoSrc}/third-party "$out"
-          cp -r ${monorepoSrc}/llvm "$out"
-          cp -r ${monorepoSrc}/clang "$out"
-          cp -r ${monorepoSrc}/clang-tools-extra "$out"
-          cp -r ${monorepoSrc}/mlir "$out"
-        ''
-        + lib.optionalString (lib.versionAtLeast version "23") ''
-          cp -r ${monorepoSrc}/libc "$out"
-        ''
-      )
+      runCommand "${pname}-src-${version}"
+        {
+          strictDeps = true;
+          __structuredAttrs = true;
+        }
+        (
+          ''
+            mkdir -p "$out"
+            cp -r ${monorepoSrc}/cmake "$out"
+            cp -r ${monorepoSrc}/third-party "$out"
+            cp -r ${monorepoSrc}/llvm "$out"
+            cp -r ${monorepoSrc}/clang "$out"
+            cp -r ${monorepoSrc}/clang-tools-extra "$out"
+            cp -r ${monorepoSrc}/mlir "$out"
+          ''
+          + lib.optionalString (lib.versionAtLeast version "23") ''
+            cp -r ${monorepoSrc}/libc "$out"
+          ''
+        )
     else
       src;
 
