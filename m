From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfium: provide CMake package configuration
Date: Sun, 11 Oct 2026 21:20:09 +0000
Message-ID: <572969.patch.63a02a269cb1@nixpkgs.nixlore.dev>
In-Reply-To: <572969@nixpkgs.nixlore.dev>
References: <572969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572969/commits/63a02a269cb1da4d2556439c74df7dbadd04e2fd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was shipped with pdfium-binaries. It's not part of upstream, but it's
useful to carry it over into the source-based build and it lets us stay
backwards compatible with previous pdfium-binaries arrangement.

Fixes #572760

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/pd/pdfium/PDFiumConfig.cmake.in | 17 +++++++++++++++++
 pkgs/by-name/pd/pdfium/package.nix           | 11 ++++++++++-
 pkgs/by-name/pd/pdfium/tests/CMakeLists.txt  |  7 +++++++
 pkgs/by-name/pd/pdfium/tests/cmake.nix       | 18 ++++++++++++++++++
 4 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/pd/pdfium/PDFiumConfig.cmake.in
 create mode 100644 pkgs/by-name/pd/pdfium/tests/CMakeLists.txt
 create mode 100644 pkgs/by-name/pd/pdfium/tests/cmake.nix

diff --git a/pkgs/by-name/pd/pdfium/PDFiumConfig.cmake.in b/pkgs/by-name/pd/pdfium/PDFiumConfig.cmake.in
new file mode 100644
index 000000000000..16ab2be84722
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/PDFiumConfig.cmake.in
@@ -0,0 +1,17 @@
+set(PDFium_VERSION "@version@")
+set(PDFium_INCLUDE_DIR "@dev@/include/public")
+set(PDFium_LIBRARY "@out@/lib/libpdfium@sharedLibrary@")
+
+if(NOT TARGET pdfium)
+  add_library(pdfium SHARED IMPORTED)
+  set_target_properties(pdfium PROPERTIES
+    IMPORTED_LOCATION "${PDFium_LIBRARY}"
+    INTERFACE_INCLUDE_DIRECTORIES "${PDFium_INCLUDE_DIR};${PDFium_INCLUDE_DIR}/cpp"
+  )
+endif()
+
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(PDFium
+  REQUIRED_VARS PDFium_LIBRARY PDFium_INCLUDE_DIR
+  VERSION_VAR PDFium_VERSION
+)
diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 61e18d587854..9e2a53c4fcfe 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -422,11 +422,17 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $dev/include $out/lib
+    mkdir -p $dev/include $dev/lib/cmake/PDFium $out/lib
 
     cp -r ../../public $dev/include/
     install -m0644 libpdfium${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/
 
+    substitute ${./PDFiumConfig.cmake.in} $dev/lib/cmake/PDFium/PDFiumConfig.cmake \
+      --subst-var-by version ${finalAttrs.passthru.fullVersion} \
+      --subst-var-by dev "$dev" \
+      --subst-var-by out "$out" \
+      --subst-var-by sharedLibrary ${stdenv.hostPlatform.extensions.sharedLibrary}
+
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
       install_name_tool -id \
         "$out/lib/libpdfium${stdenv.hostPlatform.extensions.sharedLibrary}" \
@@ -456,6 +462,9 @@ stdenv.mkDerivation (finalAttrs: {
         cross = pkgsCross.aarch64-multiplatform.pdfium;
       }
       // lib.optionalAttrs canRunTests {
+        cmake = pkgsBuildHost.callPackage ./tests/cmake.nix {
+          pdfium = finalAttrs.finalPackage;
+        };
         integration = pkgsBuildHost.callPackage ./tests {
           pdfium = finalAttrs.finalPackage;
         };
diff --git a/pkgs/by-name/pd/pdfium/tests/CMakeLists.txt b/pkgs/by-name/pd/pdfium/tests/CMakeLists.txt
new file mode 100644
index 000000000000..e005fedc0ce2
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/tests/CMakeLists.txt
@@ -0,0 +1,7 @@
+cmake_minimum_required(VERSION 3.16)
+project(pdfium-integration-test LANGUAGES C)
+
+find_package(PDFium REQUIRED)
+
+add_executable(pdfium-integration-test integration.c)
+target_link_libraries(pdfium-integration-test PRIVATE pdfium)
diff --git a/pkgs/by-name/pd/pdfium/tests/cmake.nix b/pkgs/by-name/pd/pdfium/tests/cmake.nix
new file mode 100644
index 000000000000..7af50c1ccc74
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/tests/cmake.nix
@@ -0,0 +1,18 @@
+{
+  cmake,
+  pdfium,
+  runCommandCC,
+}:
+
+runCommandCC "pdfium-cmake-test"
+  {
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [ pdfium ];
+  }
+  ''
+    cmake -S ${./.} -B build
+    cmake --build build
+
+    ./build/pdfium-integration-test
+    touch $out
+  ''
