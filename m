From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftpm: update helper patch for SwiftPM 6.3
Date: Tue, 13 Oct 2026 11:35:05 +0000
Message-ID: <573570.patch.6c3b6347d703@nixpkgs.nixlore.dev>
In-Reply-To: <573570@nixpkgs.nixlore.dev>
References: <573570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573570/commits/6c3b6347d703bd69f1e2df8392ff399abffaed1d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swiftpm/package.nix      |  4 +-
 ...l-the-Darwin-testing-helper-for-the-.patch | 49 +++++++++++++++++++
 .../patches/0012-darwin-testing-helper.patch  | 29 -----------
 3 files changed, 50 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-Build-and-install-the-Darwin-testing-helper-for-the-.patch
 delete mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
index 4dd1806d3626..12c91307b5b5 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
@@ -92,10 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/swiftlang/swift-package-manager/commit/e1910f814cc1be40c709c3987a29488b9bee2f92.patch?full_index=1";
       hash = "sha256-4Ew/cKlk+Zn8cIQvh0jQy4Fz+xGYBYwch4+SBu1nKpI=";
     })
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Include the Darwin testing helper in the CMake-built package.
-    ./patches/0012-darwin-testing-helper.patch
+    ./patches/0012-Build-and-install-the-Darwin-testing-helper-for-the-.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-Build-and-install-the-Darwin-testing-helper-for-the-.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-Build-and-install-the-Darwin-testing-helper-for-the-.patch
new file mode 100644
index 000000000000..8588abc520e6
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-Build-and-install-the-Darwin-testing-helper-for-the-.patch
@@ -0,0 +1,49 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: kinnrai <me@kinnrai.com>
+Date: Tue, 13 Oct 2026 06:55:27 -0400
+Subject: [PATCH 12/12] Build and install the Darwin testing helper for the
+ CMake-based package.
+
+Upstream supports CMake builds on macOS only for bootstrapping. Nixpkgs
+distributes the CMake-built tools, so include the helper required to run
+Swift Testing tests.
+
+https://github.com/swiftlang/swift-package-manager/issues/10600
+---
+ Sources/CMakeLists.txt                        | 4 ++++
+ Sources/swiftpm-testing-helper/CMakeLists.txt | 8 ++++++++
+ 2 files changed, 12 insertions(+)
+ create mode 100644 Sources/swiftpm-testing-helper/CMakeLists.txt
+
+diff --git a/Sources/CMakeLists.txt b/Sources/CMakeLists.txt
+index bac60ca63..416d3a6d4 100644
+--- a/Sources/CMakeLists.txt
++++ b/Sources/CMakeLists.txt
+@@ -47,6 +47,10 @@ add_subdirectory(XCBuildSupport)
+ add_subdirectory(SwiftBuildSupport)
+ add_subdirectory(tsan_utils)
+ 
++if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
++  add_subdirectory(swiftpm-testing-helper)
++endif()
++
+ if(SwiftPM_ENABLE_RUNTIME)
+   add_subdirectory(Runtimes)
+   # NOTE: maintain the custom output directory for the ManifestAPI modules to
+diff --git a/Sources/swiftpm-testing-helper/CMakeLists.txt b/Sources/swiftpm-testing-helper/CMakeLists.txt
+new file mode 100644
+index 000000000..542dde91d
+--- /dev/null
++++ b/Sources/swiftpm-testing-helper/CMakeLists.txt
+@@ -0,0 +1,8 @@
++add_executable(swiftpm-testing-helper
++  Entrypoint.swift)
++
++target_compile_options(swiftpm-testing-helper PRIVATE
++  -parse-as-library)
++
++install(TARGETS swiftpm-testing-helper
++  RUNTIME DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/swift/pm")
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch
deleted file mode 100644
index dcf6db96301d..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-Build and install the Darwin testing helper for the CMake-based package.
-
-Upstream supports CMake builds on macOS only for bootstrapping. Nixpkgs
-distributes the CMake-built tools, so include the helper required to run
-Swift Testing tests.
-
-https://github.com/swiftlang/swift-package-manager/issues/10600
-
---- a/Sources/CMakeLists.txt
-+++ b/Sources/CMakeLists.txt
-@@ -49,3 +49,7 @@
- add_subdirectory(XCBuildSupport)
- add_subdirectory(SwiftBuildSupport)
- add_subdirectory(tsan_utils)
-+
-+if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
-+  add_subdirectory(swiftpm-testing-helper)
-+endif()
---- /dev/null
-+++ b/Sources/swiftpm-testing-helper/CMakeLists.txt
-@@ -0,0 +1,8 @@
-+add_executable(swiftpm-testing-helper
-+  Entrypoint.swift)
-+
-+target_compile_options(swiftpm-testing-helper PRIVATE
-+  -parse-as-library)
-+
-+install(TARGETS swiftpm-testing-helper
-+  RUNTIME DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/swift/pm")
