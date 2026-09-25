From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhd: 4.10.0.0 -> 4.11.0.0
Date: Fri, 25 Sep 2026 06:50:59 +0000
Message-ID: <566730.patch.eabb98b070d4@nixpkgs.nixlore.dev>
In-Reply-To: <566730@nixpkgs.nixlore.dev>
References: <566730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566730/commits/eabb98b070d4a15b6dd56ce7debb219028cbbcc8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/EttusResearch/uhd/releases/tag/v4.11.0.0
Diff: https://github.com/EttusResearch/uhd/compare/v4.10.0.0...v4.11.0.0
---
 .../uhd/downstream-pkgs-boost1.89-fix.patch   | 46 -------------------
 pkgs/by-name/uh/uhd/package.nix               | 31 +++++++------
 2 files changed, 17 insertions(+), 60 deletions(-)
 delete mode 100644 pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch

diff --git a/pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch b/pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch
deleted file mode 100644
index 51521067c170..000000000000
--- a/pkgs/by-name/uh/uhd/downstream-pkgs-boost1.89-fix.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-commit 57706d6f6c9117fbd919228a06365aa6a1999f8a
-Author: Doron Behar <doron.behar@gmail.com>
-Date:   Thu Jul 30 13:15:25 2026 +0300
-
-    cmake: Remove `Boost::system` from `UHDConfig.cmake` component list
-    
-    Boost.System has been header-only since Boost 1.69, and as of Boost 1.89
-    its CMake package config was removed entirely.[1]
-    
-    This makes the `find_dependency(Boost ... COMPONENTS ... system ...)`
-    call in the installed `UHDConfig.cmake` fail on any downstream project
-    that does `find_package(UHD)` while linked against `Boost >= 1.89`.
-    
-    Timeline of how this happened, for reference:
-    
-    - Up to and including v4.9.0.1, UHDConfig.cmake.in had no Boost
-      dependency check at all.
-    - ab724a30ec59219b6556a95a76247277aa90854f introduced the
-      `find_dependency(Boost ... COMPONENTS ... system ...)` call here, to
-      correctly declare Boost as a transitive dependency of the newly added
-      `UHD::uhd` imported target.
-    - c45c296d8fd8d23e1f8cf0b154c23556d90973b0 fixed UHD's own build to stop
-      requiring `Boost::system`, in response to it being dropped as of Boost
-      1.89. That commit did not touch `UHDConfig.cmake.in`, which had only
-      just gained its own separate `Boost::system` reference ten days
-      earlier via ab724a30ec59219b6556a95a76247277aa90854f, and so was
-      missed.
-    - `v4.10.0.0` ships with both commits, making it the first release where
-      `UHDConfig.cmake.in`'s Boost dependency check exists but still lists
-      `system`, breaking `find_package(UHD)` for any consumer linked against
-      Boost >= 1.89.
-    
-    [1]: https://github.com/boostorg/system/commit/7a495bb46d7ccd808e4be2a6589260839b0fd3a3
-
-diff --git a/host/cmake/Modules/UHDConfig.cmake.in b/host/cmake/Modules/UHDConfig.cmake.in
-index 85fc3e158..ac7417684 100644
---- a/host/cmake/Modules/UHDConfig.cmake.in
-+++ b/host/cmake/Modules/UHDConfig.cmake.in
-@@ -30,7 +30,6 @@ find_dependency(Boost ${UHD_BOOST_MIN_VERSION}
-   date_time
-   filesystem
-   program_options
--  system
-   serialization
-   thread
-   unit_test_framework
diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index 190171dc6115..0c989c988a90 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -14,6 +14,9 @@
   enableExamples ? false,
   enableUtils ? true,
   libusb1,
+  protobuf,
+  grpc,
+  openssl,
   # Disable dpdk for now due to compilation issues.
   enableDpdk ? false,
   dpdk,
@@ -35,7 +38,7 @@
 }:
 
 let
-  inherit (lib) optionals cmakeBool;
+  inherit (lib) optionals cmakeBool cmakeFeature;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   #
   #     nix-shell maintainers/scripts/update.nix --argstr package uhd --arg commit true
   #
-  version = "4.10.0.0";
+  version = "4.11.0.0";
 
   outputs = [
     "out"
@@ -57,22 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     # The updateScript relies on the `src` using `hash`, and not `sha256. To
     # update the correct hash for the `src` vs the `uhdImagesSrc`
-    hash = "sha256-nqazjHfYIVbqFnfiHdkz1Glws4+t5rgWmojWbi0Ymk8=";
+    hash = "sha256-L8bd9KP3WauFKN6jEI5VECaTBgEuB8IcSiiLbXFMWZY=";
   };
   # Firmware images are downloaded (pre-built) from the respective release on Github
   uhdImagesSrc = fetchurl {
     url = "https://github.com/EttusResearch/uhd/releases/download/v${finalAttrs.version}/uhd-images_${finalAttrs.version}.tar.xz";
     # Please don't convert this to a hash, in base64, see comment near src's
     # hash.
-    sha256 = "1pqx5ajg1z8jk1lfh44m58sqf6ypbvn9jm89walfc1h38q4ykj38";
+    sha256 = "0b5hy1bjyhd5s2b98jdjfk8r7aa939z6jwfnpl5qqp4dvhiyc9bm";
   };
 
-  patches = [
-    # Fixes detection of uhd for packages that depend on uhd, see:
-    # https://github.com/EttusResearch/uhd/pull/939
-    ./downstream-pkgs-boost1.89-fix.patch
-  ];
-
   inherit (finalAttrs.finalPackage.passthru) pythonPath;
   passthru = {
     runtimePython = python3.withPackages (ps: finalAttrs.finalPackage.passthru.pythonPath);
@@ -155,17 +152,21 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: Check if this still needed
     # ABI differences GCC 7.1
     # /nix/store/wd6r25miqbk9ia53pp669gn4wrg9n9cj-gcc-7.3.0/include/c++/7.3.0/bits/vector.tcc:394:7: note: parameter passing for argument of type 'std::vector<uhd::range_t>::iterator {aka __gnu_cxx::__normal_iterator<uhd::range_t*, std::vector<uhd::range_t> >}' changed in GCC 7.1
+
+    # Force protobuf into config mode instead of using CMake's builtin module, as gRPC's later re-import of Protobuf causes conflicts with libupb targets.
+    # https://github.com/protocolbuffers/protobuf/issues/18307
+    (cmakeBool "CMAKE_FIND_PACKAGE_PREFER_CONFIG" true)
+    (cmakeFeature "GRPC_CPP_PLUGIN" (lib.getExe' grpc "grpc_cpp_plugin"))
   ]
   ++ optionals stdenv.hostPlatform.isAarch32 [
-    "-DCMAKE_CXX_FLAGS=-Wno-psabi"
+    (cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-psabi")
   ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    # Present both here and in buildInputs for cross compilation.
-    python3
-    python3.pkgs.mako
+    grpc
+    (python3.withPackages (ps: [ ps.mako ]))
     # We add this unconditionally, but actually run wrapPythonPrograms only if
     # python utilities are enabled
     python3.pkgs.wrapPython
@@ -175,6 +176,8 @@ stdenv.mkDerivation (finalAttrs: {
     ++ [
       boost
       libusb1
+      protobuf
+      openssl
     ]
     ++ optionals enableExamples [
       ncurses
