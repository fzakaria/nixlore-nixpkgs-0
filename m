From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] libldac-dec: switch to Sony AOSP source via open-vela
Date: Sun, 19 Apr 2026 19:33:45 +0000
Message-ID: <511530.patch.4da1d2673d24@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/4da1d2673d24d86ea051935504f4439f66b9d42f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the reverse-engineered O2C14 decompilation with Sony's
official LDAC source from AOSP, mirrored by Xiaomi's open-vela
project under Apache-2.0.

The O2C14 decompilation had a use-before-init bug in
ldacBT_init_handle_decode that passed UNSET (-1) as channel config,
failing with LDAC_ERR_ASSERT_CHANNEL_CONFIG (533) on every call and
breaking LDAC A2DP in PipeWire entirely. The bug was introduced when
cleaning up raw decompiler output and never fixed upstream; the
repository appears unmaintained.

The Sony source does not have this bug and additionally provides
proper versioning (2.0.72) and a complete codebase rather than a
partial decompilation.

Also add a ldacBT-dec.pc file so pipewire's meson picks it up via
pkg-config instead of the find_library fallback.
---
 .../li/libldac-dec/fix-decode-init.patch      | 24 -----
 pkgs/by-name/li/libldac-dec/package.nix       | 90 +++++++++++++------
 2 files changed, 64 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/li/libldac-dec/fix-decode-init.patch

diff --git a/pkgs/by-name/li/libldac-dec/fix-decode-init.patch b/pkgs/by-name/li/libldac-dec/fix-decode-init.patch
deleted file mode 100644
index be1b8905e27c..000000000000
--- a/pkgs/by-name/li/libldac-dec/fix-decode-init.patch
+++ /dev/null
@@ -1,24 +0,0 @@
---- a/src/ldacBT_api.o.c
-+++ b/src/ldacBT_api.o.c
-@@ -165,6 +165,10 @@
-   // tbl_ldacbt_config[0].frmlen_1ch;
-   // frmlen = 165 * channel - LDACBT_FRMHDRBYTES;
-   frmlen = tbl_ldacbt_config[0].frmlen_1ch * channel - LDACBT_FRMHDRBYTES;
-+  hLdacBT->frmlen = frmlen;
-+  hLdacBT->cm = cm;
-+  hLdacBT->cci = cci;
-+  hLdacBT->frm_status = 0;
-   /* Set Configuration Information */
-   result = ldaclib_set_config_info(
-       hLdacBT->hLDAC, hLdacBT->sfid, hLdacBT->cci, hLdacBT->frmlen, hLdacBT->frm_status);
-@@ -174,10 +178,6 @@
-   } else if (result != LDAC_S_OK) {
-     hLdacBT->error_code_api = LDACBT_GET_LDACLIB_ERROR_CODE;
-   }
--  hLdacBT->frmlen = frmlen;
--  hLdacBT->cm = cm;
--  hLdacBT->cci = cci;
--  hLdacBT->frm_status = 0;
-   hLdacBT->sfid = sfid;
-   result = ldaclib_init_decode(hLdacBT->hLDAC, nshift);
-   if (LDAC_FAILED(result)) {
diff --git a/pkgs/by-name/li/libldac-dec/package.nix b/pkgs/by-name/li/libldac-dec/package.nix
index 5d292af9996f..89fa401ea258 100644
--- a/pkgs/by-name/li/libldac-dec/package.nix
+++ b/pkgs/by-name/li/libldac-dec/package.nix
@@ -2,46 +2,84 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
-  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libldac-dec";
-  version = "0.0.2-unstable-2024-11-12";
+  version = "2.0.72";
 
   src = fetchFromGitHub {
-    owner = "O2C14";
-    repo = "libldac-dec";
-    rev = "8c15f53b97c8322c18cff3fddf6d7129dbd3d349";
-    hash = "sha256-pdeEtQXxL2pd9qTfLOEmPDn3POgo5qxRqbK807WN98s=";
+    owner = "open-vela";
+    repo = "external_libldac";
+    rev = "5b4bf66096ba0d69615efb2422ba3d023c34c2fd";
+    hash = "sha256-5jeqTyhSBtYky15Xw1lIbUxeGZMQQQdM/EQUFicyi3Y=";
   };
 
-  patches = [
-    # Fix uninitialized struct members passed to ldaclib_set_config_info in decode init
-    ./fix-decode-init.patch
+  outputs = [
+    "out"
+    "dev"
   ];
 
-  nativeBuildInputs = [ cmake ];
+  env.NIX_CFLAGS_COMPILE = "-O2 -fPIC -Wall -D_DECODE_ONLY -Iinc -Isrc";
 
-  # Upstream CMakeLists.txt doesn't have install rules
-  postPatch = ''
-    cat >> CMakeLists.txt <<'EOF'
-    install(TARGETS ldacBT_dec LIBRARY DESTINATION ''${CMAKE_INSTALL_LIBDIR})
-    EOF
+  # Verify finalAttrs.version matches LDACBT_LIB_VER_* in upstream source.
+  # Guards against silent version drift when the pinned commit changes.
+  preBuild = ''
+    awk -v want=${finalAttrs.version} '
+      /^#define LDACBT_LIB_VER_/ { v = v sep ($3+0); sep = "." }
+      END {
+        if (v != want) { print "version mismatch: package says " want ", source reports " v > "/dev/stderr"; exit 1 }
+      }
+    ' src/ldacBT_api.c
   '';
 
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
+  # Upstream ships AOSP build files and a gcc/ makefile that only knows
+  # about the in-tree layout. Compile and link directly; the entire
+  # library is two umbrella translation units.
+  buildPhase = ''
+    runHook preBuild
+
+    soname=libldacBT_dec.so.${lib.versions.major finalAttrs.version}
+    sofile=libldacBT_dec.so.${finalAttrs.version}
+
+    $CC -shared -Wl,-soname,$soname src/ldaclib.c src/ldacBT.c -lm -o $sofile
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    install -Dm644 -t $out/lib $sofile
+    ln -s $sofile $out/lib/$soname
+    ln -s $sofile $out/lib/libldacBT_dec.so
+
+    install -Dm644 inc/ldacBT.h $dev/include/ldac/ldacBT.h
+
+    mkdir -p $dev/lib/pkgconfig
+    cat > $dev/lib/pkgconfig/ldacBT-dec.pc <<EOF
+    prefix=$out
+    exec_prefix=\''${prefix}
+    libdir=$out/lib
+    includedir=$dev/include/ldac
+
+    Name: ldacBT-dec
+    Description: LDAC Bluetooth decoder
+    Version: ${finalAttrs.version}
+    Libs: -L\''${libdir} -lldacBT_dec
+    Libs.private: -lm
+    Cflags: -I\''${includedir}
+    EOF
+
+    runHook postInstall
+  '';
 
   meta = {
-    description = "LDAC decoding library implemented in another way";
-    homepage = "https://github.com/O2C14/libldac-dec";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
+    description = "Sony LDAC Bluetooth decoder library (from AOSP via open-vela)";
+    homepage = "https://github.com/open-vela/external_libldac";
+    license = lib.licenses.asl20;
+    # LDAC bitstream format assumes LE; source has endian checks
+    platforms = lib.platforms.littleEndian;
     maintainers = with lib.maintainers; [ qweered ];
   };
-}
+})
