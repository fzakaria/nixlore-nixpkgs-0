From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tt-metal: fix building with clang, move where deps are included, enable tracy
Date: Sun, 21 Sep 2025 00:32:10 +0000
Message-ID: <444813.patch.c2d8019b557b@nixpkgs.nixlore.dev>
In-Reply-To: <444813@nixpkgs.nixlore.dev>
References: <444813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444813/commits/c2d8019b557bf3171b376f7cee47086ced5c4bfb
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-metal/fix-clang.diff | 22 ++++++++++++++++++++++
 pkgs/by-name/tt/tt-metal/package.nix    | 24 +++++++++++++++---------
 pkgs/by-name/tt/tt-metal/sfpi.nix       |  2 +-
 3 files changed, 38 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/tt/tt-metal/fix-clang.diff

diff --git a/pkgs/by-name/tt/tt-metal/fix-clang.diff b/pkgs/by-name/tt/tt-metal/fix-clang.diff
new file mode 100644
index 000000000000..fcd69725df38
--- /dev/null
+++ b/pkgs/by-name/tt/tt-metal/fix-clang.diff
@@ -0,0 +1,22 @@
+diff --git a/cmake/tracy.cmake b/cmake/tracy.cmake
+index d44cb086f5..20f849afb5 100644
+--- a/cmake/tracy.cmake
++++ b/cmake/tracy.cmake
+@@ -60,7 +60,7 @@ ExternalProject_Add(
+     INSTALL_COMMAND
+         cp ${TRACY_HOME}/csvexport/build/unix/csvexport-release .
+     BUILD_COMMAND
+-        cd ${TRACY_HOME}/csvexport/build/unix && CXX=g++ TRACY_NO_LTO=1 make -f
++        cd ${TRACY_HOME}/csvexport/build/unix && TRACY_NO_LTO=1 make -f
+         ${TRACY_HOME}/csvexport/build/unix/Makefile
+ )
+ ExternalProject_Add(
+@@ -78,7 +78,7 @@ ExternalProject_Add(
+     INSTALL_COMMAND
+         cp ${TRACY_HOME}/capture/build/unix/capture-release .
+     BUILD_COMMAND
+-        cd ${TRACY_HOME}/capture/build/unix && CXX=g++ TRACY_NO_LTO=1 make -f ${TRACY_HOME}/capture/build/unix/Makefile
++        cd ${TRACY_HOME}/capture/build/unix && TRACY_NO_LTO=1 make -f ${TRACY_HOME}/capture/build/unix/Makefile
+ )
+ add_custom_target(
+     tracy_tools
diff --git a/pkgs/by-name/tt/tt-metal/package.nix b/pkgs/by-name/tt/tt-metal/package.nix
index dc6d877f7a02..cc1f69bf9713 100644
--- a/pkgs/by-name/tt/tt-metal/package.nix
+++ b/pkgs/by-name/tt/tt-metal/package.nix
@@ -12,6 +12,7 @@
   mpi,
   hwloc,
   python3,
+  capstone,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tt-metal";
@@ -22,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "tt-metal";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ZIUjZLifRVmpWpG8Ty+I+pwgpIf5r9gJkI8ULTau4OE=";
+    hash = "sha256-h2pbMJtyK7xedy3L2y8VN39p4Fyu6xS+9pzDrrE6+54=";
   };
 
   cpm = fetchurl {
@@ -32,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   sfpi = callPackage ./sfpi.nix { };
 
+  patches = [
+    ./fix-clang.diff
+  ];
+
   postUnpack = ''
     mkdir -p "$sourceRoot/runtime"
     ln -s "$sfpi" "$sourceRoot/runtime/sfpi"
@@ -46,18 +51,14 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
     (lib.cmakeFeature "VERSION_NUMERIC" finalAttrs.version)
+    (lib.cmakeBool "ENABLE_TRACY" true)
   ];
 
   preConfigure = ''
     mkdir -p build/_deps
-    ${lib.concatMapAttrsStringSep "\n"
-      (name: src: "cp -r --no-preserve=ownership,mode ${src} build/_deps/${name}-src")
-      (
-        import ./deps.nix {
-          inherit fetchFromGitHub;
-        }
-      )
-    }
+    ${lib.concatMapAttrsStringSep "\n" (
+      name: src: "cp -r --no-preserve=ownership,mode ${src} build/_deps/${name}-src"
+    ) finalAttrs.passthru.deps}
     cp $cpm build/_deps/tt-logger-src/cmake/CPM.cmake
   '';
 
@@ -81,8 +82,13 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     mpi
     hwloc
+    capstone
   ];
 
+  passthru.deps = import ./deps.nix {
+    inherit fetchFromGitHub;
+  };
+
   # Fixes the parallel hook crashing in the fixupPhase with no error.
   noAuditTmpdir = true;
 
diff --git a/pkgs/by-name/tt/tt-metal/sfpi.nix b/pkgs/by-name/tt/tt-metal/sfpi.nix
index c85b4e282777..e9d8e222fe53 100644
--- a/pkgs/by-name/tt/tt-metal/sfpi.nix
+++ b/pkgs/by-name/tt/tt-metal/sfpi.nix
@@ -33,7 +33,7 @@ runCommand "sfpi-${version}"
       {
         aarch64-linux = fetchurl {
           url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_aarch64.txz";
-          hash = "sha256-3DQrQewrKnbWNCBw3r7lkwylpKZnouLRG/QXcB6OhDU=";
+          hash = "sha256-MzI159hiitk1iyeGfQaDOQZhqGjfafpCMz6zmM3HrYs=";
         };
         x86_64-linux = fetchurl {
           url = "https://github.com/tenstorrent/sfpi/releases/download/v${version}/sfpi_${version}_x86_64.txz";
