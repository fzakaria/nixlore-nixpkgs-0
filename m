From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] include-what-you-use: move to by-name
Date: Sun, 20 Sep 2026 18:10:54 +0000
Message-ID: <565300.patch.350f124e277d@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/350f124e277df790fc32cb5012e827569aa3191b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../in/include-what-you-use/package.nix       | 75 +++++++++++++++++++
 pkgs/by-name/in/include-what-you-use/wrapper  | 26 +++++++
 .../analysis/include-what-you-use/default.nix | 71 ------------------
 .../analysis/include-what-you-use/wrapper     | 26 -------
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 101 insertions(+), 101 deletions(-)
 create mode 100644 pkgs/by-name/in/include-what-you-use/package.nix
 create mode 100755 pkgs/by-name/in/include-what-you-use/wrapper
 delete mode 100644 pkgs/development/tools/analysis/include-what-you-use/default.nix
 delete mode 100755 pkgs/development/tools/analysis/include-what-you-use/wrapper

diff --git a/pkgs/by-name/in/include-what-you-use/package.nix b/pkgs/by-name/in/include-what-you-use/package.nix
new file mode 100644
index 000000000000..959ccc7d3723
--- /dev/null
+++ b/pkgs/by-name/in/include-what-you-use/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  llvmPackages_22,
+  python3,
+}:
+
+let
+  llvmPackages = llvmPackages_22;
+in
+
+stdenv.mkDerivation rec {
+  pname = "include-what-you-use";
+  # Make sure to bump `llvmPackages` in "pkgs/top-level/all-packages.nix" to the supported version:
+  # https://github.com/include-what-you-use/include-what-you-use?tab=readme-ov-file#clang-compatibility
+  version = "0.26";
+
+  src = fetchurl {
+    url = "${meta.homepage}/downloads/${pname}-${version}.src.tar.gz";
+    hash = "sha256-UkfAyaWd+dFOiqdAj/7EE0xqSu8S9ZCSkRH7/qyTCgg=";
+  };
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = with llvmPackages; [
+    cmake
+    llvm.dev
+    llvm
+    python3
+  ];
+  buildInputs = with llvmPackages; [
+    libclang
+    clang-unwrapped
+    python3
+  ];
+
+  clang = llvmPackages.clang;
+
+  cmakeFlags = [ "-DCMAKE_PREFIX_PATH=${llvmPackages.llvm.dev}" ];
+
+  postInstall = ''
+    substituteInPlace $out/bin/iwyu_tool.py \
+      --replace-fail "'include-what-you-use'" "'$out/bin/include-what-you-use'"
+
+
+    mv $out/bin/include-what-you-use $out/bin/.include-what-you-use-unwrapped
+    mv $out/bin/iwyu_tool.py $out/bin/.iwyu_tool.py-unwrapped
+    substituteAll ${./wrapper} $out/bin/include-what-you-use
+    ln -s $out/bin/include-what-you-use $out/bin/iwyu_tool.py
+    chmod +x $out/bin/include-what-you-use
+    patchShebangs $out/bin/include-what-you-use
+  '';
+
+  meta = {
+    description = "Analyze #includes in C/C++ source files with clang";
+    longDescription = ''
+      For every symbol (type, function variable, or macro) that you use in
+      foo.cc, either foo.cc or foo.h should #include a .h file that exports the
+      declaration of that symbol.  The main goal of include-what-you-use is to
+      remove superfluous #includes, both by figuring out what #includes are not
+      actually needed for this file (for both .cc and .h files), and by
+      replacing #includes with forward-declares when possible.
+    '';
+    homepage = "https://include-what-you-use.org";
+    license = lib.licenses.bsd3;
+    maintainers = [
+      lib.maintainers.ja1den
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/in/include-what-you-use/wrapper b/pkgs/by-name/in/include-what-you-use/wrapper
new file mode 100755
index 000000000000..3fd37902cf2d
--- /dev/null
+++ b/pkgs/by-name/in/include-what-you-use/wrapper
@@ -0,0 +1,26 @@
+#!/bin/sh
+
+buildcpath() {
+  local path after
+  while (( $# )); do
+    case $1 in
+        -isystem)
+            shift
+            path=$path${path:+':'}$1
+            ;;
+        -idirafter)
+            shift
+            after=$after${after:+':'}$1
+            ;;
+    esac
+    shift
+  done
+  echo $path${after:+':'}$after
+}
+
+export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
+                                               $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
+export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
+                                                                                      $(<@clang@/nix-support/libcxx-cxxflags) \
+                                                                                      $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
+exec -a "$0" @out@/bin/.$(basename $0)-unwrapped "$@"
diff --git a/pkgs/development/tools/analysis/include-what-you-use/default.nix b/pkgs/development/tools/analysis/include-what-you-use/default.nix
deleted file mode 100644
index 6b558203663b..000000000000
--- a/pkgs/development/tools/analysis/include-what-you-use/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  llvmPackages,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "include-what-you-use";
-  # Make sure to bump `llvmPackages` in "pkgs/top-level/all-packages.nix" to the supported version:
-  # https://github.com/include-what-you-use/include-what-you-use?tab=readme-ov-file#clang-compatibility
-  version = "0.26";
-
-  src = fetchurl {
-    url = "${meta.homepage}/downloads/${pname}-${version}.src.tar.gz";
-    hash = "sha256-UkfAyaWd+dFOiqdAj/7EE0xqSu8S9ZCSkRH7/qyTCgg=";
-  };
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  nativeBuildInputs = with llvmPackages; [
-    cmake
-    llvm.dev
-    llvm
-    python3
-  ];
-  buildInputs = with llvmPackages; [
-    libclang
-    clang-unwrapped
-    python3
-  ];
-
-  clang = llvmPackages.clang;
-
-  cmakeFlags = [ "-DCMAKE_PREFIX_PATH=${llvmPackages.llvm.dev}" ];
-
-  postInstall = ''
-    substituteInPlace $out/bin/iwyu_tool.py \
-      --replace-fail "'include-what-you-use'" "'$out/bin/include-what-you-use'"
-
-
-    mv $out/bin/include-what-you-use $out/bin/.include-what-you-use-unwrapped
-    mv $out/bin/iwyu_tool.py $out/bin/.iwyu_tool.py-unwrapped
-    substituteAll ${./wrapper} $out/bin/include-what-you-use
-    ln -s $out/bin/include-what-you-use $out/bin/iwyu_tool.py
-    chmod +x $out/bin/include-what-you-use
-    patchShebangs $out/bin/include-what-you-use
-  '';
-
-  meta = {
-    description = "Analyze #includes in C/C++ source files with clang";
-    longDescription = ''
-      For every symbol (type, function variable, or macro) that you use in
-      foo.cc, either foo.cc or foo.h should #include a .h file that exports the
-      declaration of that symbol.  The main goal of include-what-you-use is to
-      remove superfluous #includes, both by figuring out what #includes are not
-      actually needed for this file (for both .cc and .h files), and by
-      replacing #includes with forward-declares when possible.
-    '';
-    homepage = "https://include-what-you-use.org";
-    license = lib.licenses.bsd3;
-    maintainers = [
-      lib.maintainers.ja1den
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/tools/analysis/include-what-you-use/wrapper b/pkgs/development/tools/analysis/include-what-you-use/wrapper
deleted file mode 100755
index 3fd37902cf2d..000000000000
--- a/pkgs/development/tools/analysis/include-what-you-use/wrapper
+++ /dev/null
@@ -1,26 +0,0 @@
-#!/bin/sh
-
-buildcpath() {
-  local path after
-  while (( $# )); do
-    case $1 in
-        -isystem)
-            shift
-            path=$path${path:+':'}$1
-            ;;
-        -idirafter)
-            shift
-            after=$after${after:+':'}$1
-            ;;
-    esac
-    shift
-  done
-  echo $path${after:+':'}$after
-}
-
-export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
-                                               $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
-export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
-                                                                                      $(<@clang@/nix-support/libcxx-cxxflags) \
-                                                                                      $(<@clang@/nix-support/libc-cflags)):@clang@/resource-root/include
-exec -a "$0" @out@/bin/.$(basename $0)-unwrapped "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 959f81ccb267..c13f95e0f291 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5070,10 +5070,6 @@ with pkgs;
   iaca_3_0 = callPackage ../development/tools/iaca/3.0.nix { };
   iaca = iaca_3_0;
 
-  include-what-you-use = callPackage ../development/tools/analysis/include-what-you-use {
-    llvmPackages = llvmPackages_22;
-  };
-
   inherit (callPackage ../applications/misc/inochi2d { })
     inochi-creator
     inochi-session
