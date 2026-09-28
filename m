From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libphonenumber: refactor cmake flags and doCheck logic
Date: Mon, 28 Sep 2026 14:36:30 +0000
Message-ID: <567892.patch.f1ed5ab1d261@nixpkgs.nixlore.dev>
In-Reply-To: <567892@nixpkgs.nixlore.dev>
References: <567892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567892/commits/f1ed5ab1d261f848f5af1f2eabae17f1bd0f0fb6
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libphonenumber/boost-1.89.patch        | 22 -------
 pkgs/by-name/li/libphonenumber/package.nix    | 66 +++++++++++--------
 2 files changed, 39 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/li/libphonenumber/boost-1.89.patch

diff --git a/pkgs/by-name/li/libphonenumber/boost-1.89.patch b/pkgs/by-name/li/libphonenumber/boost-1.89.patch
deleted file mode 100644
index 835721381768..000000000000
--- a/pkgs/by-name/li/libphonenumber/boost-1.89.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 72c1023fbf00fc48866acab05f6ccebcae7f3213 Mon Sep 17 00:00:00 2001
-From: Michael Cho <michael@michaelcho.dev>
-Date: Mon, 11 Aug 2025 17:08:15 -0400
-Subject: [PATCH] Fix build with Boost 1.89.0
-
----
- cpp/CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/cpp/CMakeLists.txt b/cpp/CMakeLists.txt
-index 27e4680ccc..39f05d2c9a 100644
---- a/cpp/CMakeLists.txt
-+++ b/cpp/CMakeLists.txt
-@@ -145,7 +145,7 @@ if (USE_BOOST)
-   if (WIN32)
-     set (Boost_USE_STATIC_LIBS ON)
-   endif ()
--  find_package (Boost 1.40.0 COMPONENTS date_time system thread)
-+  find_package (Boost 1.40.0 COMPONENTS date_time thread OPTIONAL_COMPONENTS system)
-   if (NOT Boost_FOUND)
-     print_error ("Boost Date_Time/System/Thread" "Boost")
-   endif ()
diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 76bacb09d909..92c73c7293aa 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -4,13 +4,14 @@
   fetchFromGitHub,
   buildPackages,
   cmake,
-  enableTests ? lib.meta.availableOn stdenv.buildPlatform jre,
-  gtest,
-  jre,
   pkg-config,
-  boost,
+
   icu,
   protobuf,
+  gtest,
+
+  generateMetadata ? lib.meta.availableOn stdenv.buildPlatform jre,
+  jre,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,11 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./build-reproducibility.patch
     # Fix include directory in generated cmake files with split outputs
     ./cmake-include-dir.patch
-    # Finding `boost_system` fails because the stub compiled library of
-    # Boost.System, which has been a header-only library since 1.69, was
-    # removed in 1.89.
-    # Upstream PR: https://github.com/google/libphonenumber/pull/3903
-    ./boost-1.89.patch
   ];
 
   outputs = [
@@ -51,39 +47,55 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     protobuf
   ]
-  ++ lib.optionals enableTests [
+  ++ lib.optionals generateMetadata [
     jre
   ];
 
   buildInputs = [
     icu
-    protobuf
-  ]
-  ++ lib.optionals enableTests [
+  ];
+
+  checkInputs = [
     gtest
   ];
 
-  propagatedBuildInputs = lib.optionals enableTests [
-    boost
+  propagatedBuildInputs = [
+    protobuf
   ];
 
   cmakeDir = "../cpp";
 
-  doCheck = enableTests;
+  doCheck = generateMetadata;
 
   checkTarget = "tests";
 
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
-  ]
-  ++ lib.optionals (!enableTests) [
-    (lib.cmakeBool "REGENERATE_METADATA" false)
-    (lib.cmakeBool "USE_BOOST" false)
-  ]
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages))
-    (lib.cmakeFeature "PROTOC_BIN" (lib.getExe buildPackages.protobuf))
-  ];
+  cmakeFlags =
+    assert lib.assertMsg (
+      finalAttrs.finalPackage.doCheck -> generateMetadata
+    ) "libphonenumber tests require generateMetadata to be true";
+    lib.mapAttrsToList lib.cmakeBool {
+      REGENERATE_METADATA = generateMetadata;
+
+      BUILD_GEOCODER = true;
+      USE_ALTERNATE_FORMATS = true;
+
+      # Boost is only used for missing standard library features on legacy compilers
+      # With modern libstdc++, we can simply prefer modern equivalents
+      USE_BOOST = false;
+      USE_ICU_REGEXP = true;
+      USE_STDMUTEX = true;
+      USE_STD_MAP = true;
+
+      BUILD_SHARED_LIBS = true;
+      BUILD_STATIC_LIB = true;
+    }
+    ++ [
+      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      (lib.cmakeFeature "CMAKE_CROSSCOMPILING_EMULATOR" (stdenv.hostPlatform.emulator buildPackages))
+      (lib.cmakeFeature "PROTOC_BIN" (lib.getExe buildPackages.protobuf))
+    ];
 
   meta = {
     changelog = "https://github.com/google/libphonenumber/blob/${finalAttrs.src.tag}/release_notes.txt";
