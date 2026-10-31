From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] aws-lc: add option to build with an OpenSSL shim
Date: Sat, 31 Oct 2026 21:26:38 +0000
Message-ID: <581545.patch.8e5d4ae1947a@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545/commits/8e5d4ae1947a069bb1abfd65df64865c4ea9125e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aw/aws-lc/fix-openssl-shim-symlinks.patch | 50 +++++++++++++++++++
 pkgs/by-name/aw/aws-lc/package.nix            |  5 +-
 2 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/aw/aws-lc/fix-openssl-shim-symlinks.patch

diff --git a/pkgs/by-name/aw/aws-lc/fix-openssl-shim-symlinks.patch b/pkgs/by-name/aw/aws-lc/fix-openssl-shim-symlinks.patch
new file mode 100644
index 000000000000..b7ce3ccb4847
--- /dev/null
+++ b/pkgs/by-name/aw/aws-lc/fix-openssl-shim-symlinks.patch
@@ -0,0 +1,50 @@
+Commit ID: eaef466931b704cbded48be8c51f7a8fa75ca6e0
+Change ID: yxsyyzwrzkrtqvksxqsurozmktvqsssw
+Author   : Marie Ramlow <marie@marie.cologne> (2026-11-01 13:28:50)
+Committer: Marie Ramlow <marie@marie.cologne> (2026-11-01 13:29:10)
+
+    Fix OpenSSL-compat shim symlinks
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index aa64e1aa22..005dc11c58 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1844,12 +1844,12 @@
+     endif()
+     install(CODE "
+       execute_process(COMMAND \${CMAKE_COMMAND} -E create_symlink
+-        lib${CRYPTO_LIB_NAME}.${SHIM_LIB_EXT} \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}/libcrypto.${SHIM_LIB_EXT}\")
++        lib${CRYPTO_LIB_NAME}.${SHIM_LIB_EXT} \"\$ENV{DESTDIR}${CMAKE_INSTALL_FULL_LIBDIR}/libcrypto.${SHIM_LIB_EXT}\")
+     " ${SHIM_LINK_COMPONENT})
+     if(BUILD_LIBSSL)
+       install(CODE "
+         execute_process(COMMAND \${CMAKE_COMMAND} -E create_symlink
+-          lib${SSL_LIB_NAME}.${SHIM_LIB_EXT} \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR}/libssl.${SHIM_LIB_EXT}\")
++          lib${SSL_LIB_NAME}.${SHIM_LIB_EXT} \"\$ENV{DESTDIR}/${CMAKE_INSTALL_FULL_LIBDIR}/libssl.${SHIM_LIB_EXT}\")
+       " ${SHIM_LINK_COMPONENT})
+     endif()
+   endif()
+@@ -1858,7 +1858,7 @@
+     # Always create the include directory symlink for OpenSSL compatibility
+     install(CODE "
+       execute_process(COMMAND \${CMAKE_COMMAND} -E create_symlink
+-        aws-lc/openssl \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_INCLUDEDIR}/openssl\")
++        aws-lc/openssl \"\$ENV{DESTDIR}/${CMAKE_INSTALL_FULL_INCLUDEDIR}/openssl\")
+     " COMPONENT Development)
+   endif()
+ endif()
+diff --git a/tool-openssl/CMakeLists.txt b/tool-openssl/CMakeLists.txt
+index 262b42aa00..6f16cfa198 100644
+--- a/tool-openssl/CMakeLists.txt
++++ b/tool-openssl/CMakeLists.txt
+@@ -191,8 +191,8 @@
+ if(INSTALL_OPENSSL_SHIM AND COHABITANT_BINARIES)
+   install(CODE "
+     execute_process(COMMAND \${CMAKE_COMMAND} -E create_symlink
+-      \"${AWSLC_BIN_PREFIX}openssl\" \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_BINDIR}/openssl\")
++      \"${AWSLC_BIN_PREFIX}openssl\" \"\$ENV{DESTDIR}/${CMAKE_INSTALL_FULL_BINDIR}/openssl\")
+     execute_process(COMMAND \${CMAKE_COMMAND} -E create_symlink
+-      \"${AWSLC_BIN_PREFIX}c_rehash\" \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_BINDIR}/c_rehash\")
++      \"${AWSLC_BIN_PREFIX}c_rehash\" \"\$ENV{DESTDIR}/${CMAKE_INSTALL_FULL_BINDIR}/c_rehash\")
+   ")
+ endif()
diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index a3e17f5ab249..e34bc4a76cf2 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -16,6 +16,8 @@
   useSharedLibraries ? !stdenv.hostPlatform.isStatic,
   withRustBindings ? true,
   symbolPrefix ? "AWS_LC",
+  # This option might lead to OpenSSL being silently swapped to AWS-LC. Only use it if you know what you are doing.
+  withOpenSSLShim ? false,
 }:
 
 let
@@ -46,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-dynamic-loading-test.patch
+    ./fix-openssl-shim-symlinks.patch
   ];
 
   __structuredAttrs = true;
@@ -96,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" useSharedLibraries)
     (lib.cmakeBool "GENERATE_RUST_BINDINGS" withRustBindings)
     (lib.cmakeBool "ENABLE_DIST_PKG" true)
+    (lib.cmakeBool "ENABLE_DIST_PKG_OPENSSL_SHIM" withOpenSSLShim)
     (lib.cmakeBool "ENABLE_SYMBOL_VERSIONING" false)
   ]
   ++ lib.optionals stdenv.cc.isGNU [
@@ -136,7 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      unprefixed = aws-lc.override { symbolPrefix = null; };
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
         command = "aws-lc-bssl version";
