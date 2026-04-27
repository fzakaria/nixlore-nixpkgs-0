From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] megacmd: switch to source based pdfium
Date: Mon, 27 Apr 2026 04:31:50 +0000
Message-ID: <513864.patch.0031500e081e@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/0031500e081ee27d6d3b91d1b79b84ceaeac0efd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.4 xhigh
---
 pkgs/by-name/me/megacmd/package.nix             | 12 +++++++-----
 .../me/megacmd/pdfium-from-nixpkgs.patch        | 17 +++++++++++++++++
 2 files changed, 24 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/me/megacmd/pdfium-from-nixpkgs.patch

diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index e6fc4c56152d..a15384815f64 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -15,7 +15,7 @@
   libzen,
   makeWrapper,
   nix-update-script,
-  pdfium-binaries,
+  pdfium,
   pkg-config,
   readline,
   sqlite,
@@ -46,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/meganz/MEGAcmd/pull/1067
     ./no-vcpkg.patch
 
+    # Accept PDFium paths directly from nixpkgs instead of requiring pkg-config.
+    ./pdfium-from-nixpkgs.patch
+
     # use cmake option to enable the updater instead of depending on os
     # https://github.com/meganz/MEGAcmd/pull/1117
     ./disable-updater.patch
@@ -64,12 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "check_function_exists(aio_write, HAVE_AIO_RT)" "check_function_exists(aio_write HAVE_AIO_RT)"
 
     # cryptopp on nixpkgs has libcryptopp.pc, not libcrypto++.pc
-    # pdfium-binaries{,-v8} in nixpkgs does not provide a pc file but only a cmake file
     # libicui18n is needed (https://github.com/meganz/sdk/pull/2769)
     substituteInPlace sdk/cmake/modules/sdklib_libraries.cmake \
       --replace-fail "pkg_check_modules(cryptopp REQUIRED IMPORTED_TARGET libcrypto++)" "pkg_check_modules(cryptopp REQUIRED IMPORTED_TARGET libcryptopp)" \
-      --replace-fail "pkg_check_modules(pdfium REQUIRED IMPORTED_TARGET pdfium)" "find_package(PDFium)" \
-      --replace-fail "target_link_libraries(SDKlib PRIVATE PkgConfig::pdfium)" "target_link_libraries(SDKlib PRIVATE pdfium)" \
       --replace-fail "find_package(ICU COMPONENTS uc data REQUIRED)" "find_package(ICU COMPONENTS i18n uc data REQUIRED)" \
       --replace-fail "target_link_libraries(SDKlib PRIVATE ICU::uc ICU::data)" "target_link_libraries(SDKlib PRIVATE ICU::i18n ICU::uc ICU::data)"
   '';
@@ -106,13 +106,15 @@ stdenv.mkDerivation (finalAttrs: {
     libsodium
     libuv
     libzen
-    pdfium-binaries
+    pdfium
     readline
     sqlite
   ];
 
   cmakeFlags = [
     (lib.cmakeFeature "VCPKG_ROOT" "") # fallback to pkg-config instead of vcpkg
+    (lib.cmakeFeature "PDFIUM_INCLUDE_DIR" "${lib.getDev pdfium}/include/public")
+    (lib.cmakeFeature "PDFIUM_LIBRARY" "${lib.getLib pdfium}/lib/libpdfium${stdenv.hostPlatform.extensions.sharedLibrary}")
     (lib.cmakeBool "ENABLE_UPDATER" false)
     (lib.cmakeBool "USE_FREEIMAGE" false) # freeimage was removed from nixpkgs
     (lib.cmakeBool "USE_PCRE" false) # causes link errors and is not needed anyway (use std::regex instead)
diff --git a/pkgs/by-name/me/megacmd/pdfium-from-nixpkgs.patch b/pkgs/by-name/me/megacmd/pdfium-from-nixpkgs.patch
new file mode 100644
index 000000000000..0392ed5006f9
--- /dev/null
+++ b/pkgs/by-name/me/megacmd/pdfium-from-nixpkgs.patch
@@ -0,0 +1,17 @@
+diff --git a/sdk/cmake/modules/sdklib_libraries.cmake b/sdk/cmake/modules/sdklib_libraries.cmake
+index 8ef04608..a0a53e73 100644
+--- a/sdk/cmake/modules/sdklib_libraries.cmake
++++ b/sdk/cmake/modules/sdklib_libraries.cmake
+@@ -143,7 +143,11 @@ macro(load_sdklib_libraries)
+         endif()
+
+         if(USE_PDFIUM)
+-            pkg_check_modules(pdfium REQUIRED IMPORTED_TARGET pdfium)
++            add_library(PkgConfig::pdfium SHARED IMPORTED)
++            set_target_properties(PkgConfig::pdfium PROPERTIES
++                IMPORTED_LOCATION "${PDFIUM_LIBRARY}"
++                INTERFACE_INCLUDE_DIRECTORIES "${PDFIUM_INCLUDE_DIR}"
++            )
+             target_link_libraries(SDKlib PRIVATE PkgConfig::pdfium)
+             set(HAVE_PDFIUM 1)
+         endif()
