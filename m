From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sipsimple: rename and modernize
Date: Thu, 08 Jan 2026 14:47:48 +0000
Message-ID: <478090.patch.fd862d3f94a0@nixpkgs.nixlore.dev>
In-Reply-To: <478090@nixpkgs.nixlore.dev>
References: <478090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478090/commits/fd862d3f94a0a1b027b5d41857f912ed2f608488
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Follow upstream and rename from `sipsimple` to `python3-sipsimple`
- Use `finalAttrs` fixpoint pattern

(cherry picked from commit 1b6bf4b9aacc0bcd3f6c8d4533b28b13d7afe552)
---
 pkgs/by-name/bl/blink-qt/package.nix          |   2 +-
 pkgs/by-name/sy/sylkserver/package.nix        |   2 +-
 .../python3-sipsimple/default.nix             | 162 +++++++++++++++++
 .../python3-sipsimple/pjsip-0001-NEON.patch   | 133 ++++++++++++++
 .../python3-sipsimple/pjsip-0002-RISC-V.patch |  96 ++++++++++
 .../pjsip-0003-LoongArch64.patch              |  56 ++++++
 .../python-modules/sipsimple/default.nix      | 165 ------------------
 .../sipsimple/pjsip-0001-NEON.patch           | 133 --------------
 .../sipsimple/pjsip-0002-RISC-V.patch         |  96 ----------
 .../sipsimple/pjsip-0003-LoongArch64.patch    |  56 ------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   4 +-
 12 files changed, 452 insertions(+), 454 deletions(-)
 create mode 100644 pkgs/development/python-modules/python3-sipsimple/default.nix
 create mode 100644 pkgs/development/python-modules/python3-sipsimple/pjsip-0001-NEON.patch
 create mode 100644 pkgs/development/python-modules/python3-sipsimple/pjsip-0002-RISC-V.patch
 create mode 100644 pkgs/development/python-modules/python3-sipsimple/pjsip-0003-LoongArch64.patch
 delete mode 100644 pkgs/development/python-modules/sipsimple/default.nix
 delete mode 100644 pkgs/development/python-modules/sipsimple/pjsip-0001-NEON.patch
 delete mode 100644 pkgs/development/python-modules/sipsimple/pjsip-0002-RISC-V.patch
 delete mode 100644 pkgs/development/python-modules/sipsimple/pjsip-0003-LoongArch64.patch

diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index 4c6dde719b68..e5667fcdebfb 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -55,7 +55,7 @@ python3Packages.buildPythonApplication rec {
     python3-application
     python3-eventlib
     python3-gnutls
-    sipsimple
+    python3-sipsimple
     sqlobject
     standard-imghdr
     xcaplib
diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
index 154cfcdb3db5..566d9ce26e64 100644
--- a/pkgs/by-name/sy/sylkserver/package.nix
+++ b/pkgs/by-name/sy/sylkserver/package.nix
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication rec {
     msrplib
     python3-eventlib
     python3-gnutls
-    sipsimple
+    python3-sipsimple
     wokkel
     xcaplib
   ];
diff --git a/pkgs/development/python-modules/python3-sipsimple/default.nix b/pkgs/development/python-modules/python3-sipsimple/default.nix
new file mode 100644
index 000000000000..0cb17e89985b
--- /dev/null
+++ b/pkgs/development/python-modules/python3-sipsimple/default.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  fetchpatch,
+  nix-update-script,
+  cython,
+  setuptools,
+  alsa-lib,
+  ffmpeg_7,
+  libopus,
+  libuuid,
+  libv4l,
+  libvpx,
+  opencore-amr,
+  openssl,
+  pkg-config,
+  sqlite,
+  x264,
+  python3-application,
+}:
+let
+  applyPatchesWhenAvailable =
+    extDep: dir:
+    lib.optionalString (extDep ? patches) (
+      lib.strings.concatMapStringsSep "\n" (patch: ''
+        echo "Applying patch ${patch}"
+        patch -p1 -d ${dir} < ${patch}
+      '') extDep.patches
+    );
+in
+buildPythonPackage (finalAttrs: {
+  pname = "python3-sipsimple";
+  version = "5.3.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-sipsimple";
+    tag = "${finalAttrs.version}-mac";
+    hash = "sha256-kDXVzLmgfXxm8phKrV7DvPuZ9O2iNFo1s6Lc0jcc/dM=";
+  };
+
+  patches = [
+    # Remove when version > 5.3.3.2-mac
+    (fetchpatch {
+      name = "0001-python3-sipsimple-port-to-cython-3.patch";
+      url = "https://github.com/AGProjects/python3-sipsimple/commit/ccbbbb0225b2417bdf6ae07da96bffe367e242be.patch";
+      hash = "sha256-MBiM9/yS5yX9QoZT7p76PI2rbBr22fZw6TAT4tw9iZk=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace get_dependencies.sh \
+      --replace-fail 'sudo apt' 'echo Skipping sudo apt'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [
+    alsa-lib
+    ffmpeg_7
+    libopus
+    libuuid
+    libv4l
+    libvpx
+    opencore-amr
+    openssl
+    sqlite
+    x264
+  ];
+
+  dependencies = [
+    python3-application
+  ];
+
+  preConfigure = ''
+    ln -s ${finalAttrs.passthru.extDeps.pjsip.src} deps/${finalAttrs.passthru.extDeps.pjsip.version}.tar.gz
+    cp -r --no-preserve=all ${finalAttrs.passthru.extDeps.zrtpcpp.src} deps/ZRTPCPP
+
+    bash ./get_dependencies.sh
+  ''
+  + applyPatchesWhenAvailable finalAttrs.passthru.extDeps.pjsip "deps/pjsip"
+  + applyPatchesWhenAvailable finalAttrs.passthru.extDeps.zrtpcpp "deps/ZRTPCPP"
+  + ''
+    # Fails to link some static libs due to missing -lc DSO. Just use the compiler frontend instead of raw ld.
+    substituteInPlace deps/pjsip/build/rules.mak \
+      --replace-fail '$(LD)' "$CC"
+
+    # Incompatible pointers (not const)
+    substituteInPlace deps/pjsip/pjmedia/src/pjmedia-codec/ffmpeg_vid_codecs.c \
+      --replace-fail '&payload,' '(const pj_uint8_t **)&payload,'
+  '';
+
+  # no upstream tests exist
+  doCheck = false;
+
+  pythonImportsCheck = [ "sipsimple" ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^(.*)-mac$"
+      ];
+    };
+    extDeps = {
+      pjsip = rec {
+        # Hardcoded in get_dependencies.sh, checked at buildtime
+        # need tarball specifically for buildscript to detect it
+        version = "2.10";
+        src = fetchurl {
+          url = "https://github.com/pjsip/pjproject/archive/${version}.tar.gz";
+          hash = "sha256-k2pMW5hgG1IyVGOjl93xGrQQbGp7BPjcfN03fvu1l94=";
+        };
+        patches = [
+          # Backported https://github.com/pjsip/pjproject/commit/4a8d180529d6ffb0760838b1f8cadc4cb5f7ac03
+          ./pjsip-0001-NEON.patch
+
+          # Backported https://github.com/pjsip/pjproject/commit/f56fd48e23982c47f38574a3fd93ebf248ef3762
+          ./pjsip-0002-RISC-V.patch
+
+          # Backported https://github.com/pjsip/pjproject/commit/f94b18ef6e0c0b5d34eb274f85ac0a3b2cf9107a
+          ./pjsip-0003-LoongArch64.patch
+        ];
+      };
+      zrtpcpp = rec {
+        # Hardcoded in get_dependencies.sh, NOT checked at buildtime
+        rev = "6b3cd8e6783642292bad0c21e3e5e5ce45ff3e03";
+        src = fetchFromGitHub {
+          owner = "wernerd";
+          repo = "ZRTPCPP";
+          inherit rev;
+          hash = "sha256-pGng1Y9N51nGBpiZbn2NTx4t2NGg4qkmbghTscJVhIA=";
+          postFetch = ''
+            # fix build with gcc15
+            sed -e '9i #include <cstdint>' -i $out/zrtp/EmojiBase32.cpp
+          '';
+        };
+      };
+    };
+  };
+
+  meta = {
+    description = "SIP SIMPLE SDK written in Python";
+    homepage = "https://sipsimpleclient.org/";
+    downloadPage = "https://github.com/AGProjects/python3-sipsimple";
+    license = lib.licenses.gpl3Plus;
+    teams = [ lib.teams.ngi ];
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+})
diff --git a/pkgs/development/python-modules/python3-sipsimple/pjsip-0001-NEON.patch b/pkgs/development/python-modules/python3-sipsimple/pjsip-0001-NEON.patch
new file mode 100644
index 000000000000..69b87f101a0f
--- /dev/null
+++ b/pkgs/development/python-modules/python3-sipsimple/pjsip-0001-NEON.patch
@@ -0,0 +1,133 @@
+From c18466834e4f845dfc9383c6944a72f31a78fafc Mon Sep 17 00:00:00 2001
+From: Andrey <loukhnov@lotes-tm.ru>
+Date: Thu, 14 Nov 2024 05:51:54 +0300
+Subject: [PATCH 1/3] Correct cpu features detection during cross-compiation
+ (#4151)
+
+---
+ aconfigure    | 48 +++++++++++++++++++++++++++++++++++++++++++++---
+ aconfigure.ac | 35 ++++++++++++++++++++++++++++++++---
+ 2 files changed, 77 insertions(+), 6 deletions(-)
+
+diff --git a/aconfigure b/aconfigure
+index 57716969d..eac120472 100755
+--- a/aconfigure
++++ b/aconfigure
+@@ -8997,6 +8997,36 @@ $as_echo "Checking if libyuv is disabled...no" >&6; }
+ fi
+ 
+ 
++SAVED_CFLAGS="$CFLAGS"
++case $target_cpu in
++	arm*)
++        CFLAGS="-mfpu=neon $CFLAGS"
++	;;
++	aarch64*)
++        CFLAGS="-march=armv8-a+simd $CFLAGS"
++	;;
++esac
++cat confdefs.h - <<_ACEOF >conftest.$ac_ext
++/* end confdefs.h.  */
++
++int
++main (void)
++{
++
++  ;
++  return 0;
++}
++_ACEOF
++if ac_fn_c_try_compile "$LINENO"
++then :
++  ax_cv_support_neon_ext=yes
++else $as_nop
++  ax_cv_support_neon_ext=no
++
++fi
++rm -f core conftest.err conftest.$ac_objext conftest.beam conftest.$ac_ext
++CFLAGS="$SAVED_CFLAGS"
++
+ 
+ 
+ 
+@@ -9064,9 +9094,21 @@ $as_echo "Checking if libwebrtc is disabled...no" >&6; }
+ 			;;
+ 		     *win32* | *w32* | *darwin* | *linux*)
+                          case $target in
+-                             armv7l*gnueabihf)
+-                                 ac_webrtc_instset=neon
+-                                 ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
++                             arm*gnueabihf)
++                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
++                                     ac_webrtc_instset=neon
++                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
++                                 else
++                                     ac_webrtc_instset=generic
++                                 fi
++                                 ;;
++                             aarch64*)
++                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
++                                     ac_webrtc_instset=neon
++                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
++                                 else
++                                     ac_webrtc_instset=generic
++                                 fi
+                                  ;;
+                              arm-apple-darwin*)
+                                  ac_webrtc_instset=neon
+diff --git a/aconfigure.ac b/aconfigure.ac
+index 48ff9f18e..fc472c7de 100644
+--- a/aconfigure.ac
++++ b/aconfigure.ac
+@@ -2057,6 +2057,23 @@ AC_ARG_ENABLE(libyuv,
+ 	      AC_MSG_RESULT([Checking if libyuv is disabled...no]))
+ 
+ 
++dnl proper neon detector
++SAVED_CFLAGS="$CFLAGS"
++case $target_cpu in
++	arm*)
++        CFLAGS="-mfpu=neon $CFLAGS"
++	;;
++	aarch64*)
++        CFLAGS="-march=armv8-a+simd $CFLAGS"
++	;;
++esac
++AC_COMPILE_IFELSE(
++    [AC_LANG_PROGRAM()],
++    [ax_cv_support_neon_ext=yes],
++    [ax_cv_support_neon_ext=no]
++)
++CFLAGS="$SAVED_CFLAGS"
++
+ dnl # Include webrtc
+ AC_SUBST(ac_no_webrtc)
+ AC_SUBST(ac_webrtc_instset)
+@@ -2121,9 +2138,21 @@ AC_ARG_ENABLE(libwebrtc,
+ 			;;
+ 		     *win32* | *w32* | *darwin* | *linux*)
+                          case $target in
+-                             armv7l*gnueabihf)
+-                                 ac_webrtc_instset=neon
+-                                 ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
++                             arm*gnueabihf)
++                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
++                                     ac_webrtc_instset=neon
++                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
++                                 else
++                                     ac_webrtc_instset=generic
++                                 fi
++                                 ;;
++                             aarch64*)
++                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
++                                     ac_webrtc_instset=neon
++                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
++                                 else
++                                     ac_webrtc_instset=generic
++                                 fi
+                                  ;;
+                              *)
+                                  ac_webrtc_instset=sse2
+-- 
+2.50.1
+
diff --git a/pkgs/development/python-modules/python3-sipsimple/pjsip-0002-RISC-V.patch b/pkgs/development/python-modules/python3-sipsimple/pjsip-0002-RISC-V.patch
new file mode 100644
index 000000000000..48cffcc0c375
--- /dev/null
+++ b/pkgs/development/python-modules/python3-sipsimple/pjsip-0002-RISC-V.patch
@@ -0,0 +1,96 @@
+From da5a961150fc20e48fb83ec3a279266600f47472 Mon Sep 17 00:00:00 2001
+From: Guoguo <16666742+imguoguo@users.noreply.github.com>
+Date: Tue, 12 Aug 2025 16:08:22 +0200
+Subject: [PATCH 2/3] Fix build failure on RISC-V architecture (#4173)
+
+---
+ aconfigure                               | 3 +++
+ aconfigure.ac                            | 3 +++
+ config.guess                             | 3 +++
+ config.sub                               | 2 ++
+ third_party/webrtc/src/webrtc/typedefs.h | 7 +++++++
+ 5 files changed, 18 insertions(+)
+
+diff --git a/aconfigure b/aconfigure
+index eac120472..09cd7b901 100755
+--- a/aconfigure
++++ b/aconfigure
+@@ -9114,6 +9114,9 @@ $as_echo "Checking if libwebrtc is disabled...no" >&6; }
+                                  ac_webrtc_instset=neon
+                                  ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
+                                  ;;
++                             riscv*)
++                                 ac_webrtc_instset=generic
++                                 ;;
+                              *)
+                                  ac_webrtc_instset=sse2
+                                  ;;
+diff --git a/aconfigure.ac b/aconfigure.ac
+index fc472c7de..81be8ed7b 100644
+--- a/aconfigure.ac
++++ b/aconfigure.ac
+@@ -2154,6 +2154,9 @@ AC_ARG_ENABLE(libwebrtc,
+                                      ac_webrtc_instset=generic
+                                  fi
+                                  ;;
++                             riscv*)
++                                 ac_webrtc_instset=generic
++                                 ;;
+                              *)
+                                  ac_webrtc_instset=sse2
+                                  ;;
+diff --git a/config.guess b/config.guess
+index aa04f04bd..b6f948fdc 100755
+--- a/config.guess
++++ b/config.guess
+@@ -979,6 +979,9 @@ EOF
+     ppc:Linux:*:*)
+ 	echo powerpc-unknown-linux-gnu
+ 	exit ;;
++    riscv32:Linux:*:* | riscv32be:Linux:*:* | riscv64:Linux:*:* | riscv64be:Linux:*:*)
++	echo ${UNAME_MACHINE}-unknown-linux-gnu
++	exit ;;
+     s390:Linux:*:* | s390x:Linux:*:*)
+ 	echo ${UNAME_MACHINE}-ibm-linux
+ 	exit ;;
+diff --git a/config.sub b/config.sub
+index a92e84680..3117281cb 100755
+--- a/config.sub
++++ b/config.sub
+@@ -304,6 +304,7 @@ case $basic_machine in
+ 	| pdp10 | pdp11 | pj | pjl \
+ 	| powerpc | powerpc64 | powerpc64le | powerpcle \
+ 	| pyramid \
++	| riscv | riscv32 | riscv32be | riscv64 | riscv64be \
+ 	| rl78 | rx \
+ 	| score \
+ 	| sh | sh[1234] | sh[24]a | sh[24]aeb | sh[23]e | sh[34]eb | sheb | shbe | shle | sh[1234]le | sh3ele \
+@@ -419,6 +420,7 @@ case $basic_machine in
+ 	| pdp10-* | pdp11-* | pj-* | pjl-* | pn-* | power-* \
+ 	| powerpc-* | powerpc64-* | powerpc64le-* | powerpcle-* \
+ 	| pyramid-* \
++	| riscv-* | riscv32-* | riscv32be-* | riscv64-* | riscv64be-* \
+ 	| rl78-* | romp-* | rs6000-* | rx-* \
+ 	| sh-* | sh[1234]-* | sh[24]a-* | sh[24]aeb-* | sh[23]e-* | sh[34]eb-* | sheb-* | shbe-* \
+ 	| shle-* | sh[1234]le-* | sh3ele-* | sh64-* | sh64le-* \
+diff --git a/third_party/webrtc/src/webrtc/typedefs.h b/third_party/webrtc/src/webrtc/typedefs.h
+index 3034c7e74..d8d9813fe 100644
+--- a/third_party/webrtc/src/webrtc/typedefs.h
++++ b/third_party/webrtc/src/webrtc/typedefs.h
+@@ -47,6 +47,13 @@
+ #elif defined(__pnacl__)
+ #define WEBRTC_ARCH_32_BITS
+ #define WEBRTC_ARCH_LITTLE_ENDIAN
++#elif defined(__riscv) || defined(__riscv__)
++#define WEBRTC_ARCH_LITTLE_ENDIAN
++#if __riscv_xlen == 64
++#define WEBRTC_ARCH_64_BITS
++#else
++#define WEBRTC_ARCH_32_BITS
++#endif
+ #else
+ #error Please add support for your architecture in typedefs.h
+ #endif
+-- 
+2.50.1
+
diff --git a/pkgs/development/python-modules/python3-sipsimple/pjsip-0003-LoongArch64.patch b/pkgs/development/python-modules/python3-sipsimple/pjsip-0003-LoongArch64.patch
new file mode 100644
index 000000000000..8d8c2ca50f43
--- /dev/null
+++ b/pkgs/development/python-modules/python3-sipsimple/pjsip-0003-LoongArch64.patch
@@ -0,0 +1,56 @@
+From 837d5d183588bfd42fc581a415714972f758b83d Mon Sep 17 00:00:00 2001
+From: xiaoxiaoafeifei <zhailiangliang@loongson.cn>
+Date: Tue, 12 Aug 2025 16:11:35 +0200
+Subject: [PATCH 3/3] Add support for the LoongArch64 architecture (#4386)
+
+---
+ aconfigure                               | 3 +++
+ aconfigure.ac                            | 3 +++
+ third_party/webrtc/src/webrtc/typedefs.h | 3 +++
+ 3 files changed, 9 insertions(+)
+
+diff --git a/aconfigure b/aconfigure
+index 09cd7b901..d551e6338 100755
+--- a/aconfigure
++++ b/aconfigure
+@@ -9114,6 +9114,9 @@ $as_echo "Checking if libwebrtc is disabled...no" >&6; }
+                                  ac_webrtc_instset=neon
+                                  ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
+                                  ;;
++                             loongarch*)
++                                 ac_webrtc_instset=generic
++                                 ;;
+                              riscv*)
+                                  ac_webrtc_instset=generic
+                                  ;;
+diff --git a/aconfigure.ac b/aconfigure.ac
+index 81be8ed7b..cb4552ab5 100644
+--- a/aconfigure.ac
++++ b/aconfigure.ac
+@@ -2154,6 +2154,9 @@ AC_ARG_ENABLE(libwebrtc,
+                                      ac_webrtc_instset=generic
+                                  fi
+                                  ;;
++                             loongarch*)
++                                 ac_webrtc_instset=generic
++                                 ;;
+                              riscv*)
+                                  ac_webrtc_instset=generic
+                                  ;;
+diff --git a/third_party/webrtc/src/webrtc/typedefs.h b/third_party/webrtc/src/webrtc/typedefs.h
+index d8d9813fe..2493f77cd 100644
+--- a/third_party/webrtc/src/webrtc/typedefs.h
++++ b/third_party/webrtc/src/webrtc/typedefs.h
+@@ -54,6 +54,9 @@
+ #else
+ #define WEBRTC_ARCH_32_BITS
+ #endif
++#elif defined(__loongarch64) || defined(__loongarch64__)
++#define WEBRTC_ARCH_LITTLE_ENDIAN
++#define WEBRTC_ARCH_64_BITS
+ #else
+ #error Please add support for your architecture in typedefs.h
+ #endif
+-- 
+2.50.1
+
diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
deleted file mode 100644
index 2b879db6eeed..000000000000
--- a/pkgs/development/python-modules/sipsimple/default.nix
+++ /dev/null
@@ -1,165 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchurl,
-  fetchpatch,
-  nix-update-script,
-  cython,
-  setuptools,
-  alsa-lib,
-  ffmpeg_7,
-  libopus,
-  libuuid,
-  libv4l,
-  libvpx,
-  opencore-amr,
-  openssl,
-  pkg-config,
-  sqlite,
-  x264,
-  python3-application,
-}:
-
-let
-  extDeps = {
-    pjsip = rec {
-      # Hardcoded in get_dependencies.sh, checked at buildtime
-      # need tarball specifically for buildscript to detect it
-      version = "2.10";
-      src = fetchurl {
-        url = "https://github.com/pjsip/pjproject/archive/${version}.tar.gz";
-        hash = "sha256-k2pMW5hgG1IyVGOjl93xGrQQbGp7BPjcfN03fvu1l94=";
-      };
-      patches = [
-        # Backported https://github.com/pjsip/pjproject/commit/4a8d180529d6ffb0760838b1f8cadc4cb5f7ac03
-        ./pjsip-0001-NEON.patch
-
-        # Backported https://github.com/pjsip/pjproject/commit/f56fd48e23982c47f38574a3fd93ebf248ef3762
-        ./pjsip-0002-RISC-V.patch
-
-        # Backported https://github.com/pjsip/pjproject/commit/f94b18ef6e0c0b5d34eb274f85ac0a3b2cf9107a
-        ./pjsip-0003-LoongArch64.patch
-      ];
-    };
-    zrtpcpp = rec {
-      # Hardcoded in get_dependencies.sh, NOT checked at buildtime
-      rev = "6b3cd8e6783642292bad0c21e3e5e5ce45ff3e03";
-      src = fetchFromGitHub {
-        owner = "wernerd";
-        repo = "ZRTPCPP";
-        inherit rev;
-        hash = "sha256-pGng1Y9N51nGBpiZbn2NTx4t2NGg4qkmbghTscJVhIA=";
-        postFetch = ''
-          # fix build with gcc15
-          sed -e '9i #include <cstdint>' -i $out/zrtp/EmojiBase32.cpp
-        '';
-      };
-    };
-  };
-
-  applyPatchesWhenAvailable =
-    extDep: dir:
-    lib.optionalString (extDep ? patches) (
-      lib.strings.concatMapStringsSep "\n" (patch: ''
-        echo "Applying patch ${patch}"
-        patch -p1 -d ${dir} < ${patch}
-      '') extDep.patches
-    );
-in
-buildPythonPackage rec {
-  pname = "python3-sipsimple";
-  version = "5.3.3.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "AGProjects";
-    repo = "python3-sipsimple";
-    tag = "${version}-mac";
-    hash = "sha256-kDXVzLmgfXxm8phKrV7DvPuZ9O2iNFo1s6Lc0jcc/dM=";
-  };
-
-  patches = [
-    # Remove when version > 5.3.3.2-mac
-    (fetchpatch {
-      name = "0001-python3-sipsimple-port-to-cython-3.patch";
-      url = "https://github.com/AGProjects/python3-sipsimple/commit/ccbbbb0225b2417bdf6ae07da96bffe367e242be.patch";
-      hash = "sha256-MBiM9/yS5yX9QoZT7p76PI2rbBr22fZw6TAT4tw9iZk=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace get_dependencies.sh \
-      --replace-fail 'sudo apt' 'echo Skipping sudo apt'
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  build-system = [
-    cython
-    setuptools
-  ];
-
-  buildInputs = [
-    alsa-lib
-    ffmpeg_7
-    libopus
-    libuuid
-    libv4l
-    libvpx
-    opencore-amr
-    openssl
-    sqlite
-    x264
-  ];
-
-  dependencies = [
-    python3-application
-  ];
-
-  preConfigure = ''
-    ln -s ${passthru.extDeps.pjsip.src} deps/${passthru.extDeps.pjsip.version}.tar.gz
-    cp -r --no-preserve=all ${passthru.extDeps.zrtpcpp.src} deps/ZRTPCPP
-
-    bash ./get_dependencies.sh
-  ''
-  + applyPatchesWhenAvailable extDeps.pjsip "deps/pjsip"
-  + applyPatchesWhenAvailable extDeps.zrtpcpp "deps/ZRTPCPP"
-  + ''
-    # Fails to link some static libs due to missing -lc DSO. Just use the compiler frontend instead of raw ld.
-    substituteInPlace deps/pjsip/build/rules.mak \
-      --replace-fail '$(LD)' "$CC"
-
-    # Incompatible pointers (not const)
-    substituteInPlace deps/pjsip/pjmedia/src/pjmedia-codec/ffmpeg_vid_codecs.c \
-      --replace-fail '&payload,' '(const pj_uint8_t **)&payload,'
-  '';
-
-  # no upstream tests exist
-  doCheck = false;
-
-  pythonImportsCheck = [ "sipsimple" ];
-
-  passthru = {
-    inherit extDeps;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^(.*)-mac$"
-      ];
-    };
-  };
-
-  meta = {
-    description = "SIP SIMPLE SDK written in Python";
-    homepage = "https://sipsimpleclient.org/";
-    downloadPage = "https://github.com/AGProjects/python3-sipsimple";
-    license = lib.licenses.gpl3Plus;
-    teams = [ lib.teams.ngi ];
-    maintainers = [ lib.maintainers.ethancedwards8 ];
-  };
-}
diff --git a/pkgs/development/python-modules/sipsimple/pjsip-0001-NEON.patch b/pkgs/development/python-modules/sipsimple/pjsip-0001-NEON.patch
deleted file mode 100644
index 69b87f101a0f..000000000000
--- a/pkgs/development/python-modules/sipsimple/pjsip-0001-NEON.patch
+++ /dev/null
@@ -1,133 +0,0 @@
-From c18466834e4f845dfc9383c6944a72f31a78fafc Mon Sep 17 00:00:00 2001
-From: Andrey <loukhnov@lotes-tm.ru>
-Date: Thu, 14 Nov 2024 05:51:54 +0300
-Subject: [PATCH 1/3] Correct cpu features detection during cross-compiation
- (#4151)
-
----
- aconfigure    | 48 +++++++++++++++++++++++++++++++++++++++++++++---
- aconfigure.ac | 35 ++++++++++++++++++++++++++++++++---
- 2 files changed, 77 insertions(+), 6 deletions(-)
-
-diff --git a/aconfigure b/aconfigure
-index 57716969d..eac120472 100755
---- a/aconfigure
-+++ b/aconfigure
-@@ -8997,6 +8997,36 @@ $as_echo "Checking if libyuv is disabled...no" >&6; }
- fi
- 
- 
-+SAVED_CFLAGS="$CFLAGS"
-+case $target_cpu in
-+	arm*)
-+        CFLAGS="-mfpu=neon $CFLAGS"
-+	;;
-+	aarch64*)
-+        CFLAGS="-march=armv8-a+simd $CFLAGS"
-+	;;
-+esac
-+cat confdefs.h - <<_ACEOF >conftest.$ac_ext
-+/* end confdefs.h.  */
-+
-+int
-+main (void)
-+{
-+
-+  ;
-+  return 0;
-+}
-+_ACEOF
-+if ac_fn_c_try_compile "$LINENO"
-+then :
-+  ax_cv_support_neon_ext=yes
-+else $as_nop
-+  ax_cv_support_neon_ext=no
-+
-+fi
-+rm -f core conftest.err conftest.$ac_objext conftest.beam conftest.$ac_ext
-+CFLAGS="$SAVED_CFLAGS"
-+
- 
- 
- 
-@@ -9064,9 +9094,21 @@ $as_echo "Checking if libwebrtc is disabled...no" >&6; }
- 			;;
- 		     *win32* | *w32* | *darwin* | *linux*)
-                          case $target in
--                             armv7l*gnueabihf)
--                                 ac_webrtc_instset=neon
--                                 ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
-+                             arm*gnueabihf)
-+                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
-+                                     ac_webrtc_instset=neon
-+                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
-+                                 else
-+                                     ac_webrtc_instset=generic
-+                                 fi
-+                                 ;;
-+                             aarch64*)
-+                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
-+                                     ac_webrtc_instset=neon
-+                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
-+                                 else
-+                                     ac_webrtc_instset=generic
-+                                 fi
-                                  ;;
-                              arm-apple-darwin*)
-                                  ac_webrtc_instset=neon
-diff --git a/aconfigure.ac b/aconfigure.ac
-index 48ff9f18e..fc472c7de 100644
---- a/aconfigure.ac
-+++ b/aconfigure.ac
-@@ -2057,6 +2057,23 @@ AC_ARG_ENABLE(libyuv,
- 	      AC_MSG_RESULT([Checking if libyuv is disabled...no]))
- 
- 
-+dnl proper neon detector
-+SAVED_CFLAGS="$CFLAGS"
-+case $target_cpu in
-+	arm*)
-+        CFLAGS="-mfpu=neon $CFLAGS"
-+	;;
-+	aarch64*)
-+        CFLAGS="-march=armv8-a+simd $CFLAGS"
-+	;;
-+esac
-+AC_COMPILE_IFELSE(
-+    [AC_LANG_PROGRAM()],
-+    [ax_cv_support_neon_ext=yes],
-+    [ax_cv_support_neon_ext=no]
-+)
-+CFLAGS="$SAVED_CFLAGS"
-+
- dnl # Include webrtc
- AC_SUBST(ac_no_webrtc)
- AC_SUBST(ac_webrtc_instset)
-@@ -2121,9 +2138,21 @@ AC_ARG_ENABLE(libwebrtc,
- 			;;
- 		     *win32* | *w32* | *darwin* | *linux*)
-                          case $target in
--                             armv7l*gnueabihf)
--                                 ac_webrtc_instset=neon
--                                 ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
-+                             arm*gnueabihf)
-+                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
-+                                     ac_webrtc_instset=neon
-+                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARMV7 -mfloat-abi=hard -mfpu=neon"
-+                                 else
-+                                     ac_webrtc_instset=generic
-+                                 fi
-+                                 ;;
-+                             aarch64*)
-+                                 if test "x$ax_cv_support_neon_ext" = "xyes"; then
-+                                     ac_webrtc_instset=neon
-+                                     ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
-+                                 else
-+                                     ac_webrtc_instset=generic
-+                                 fi
-                                  ;;
-                              *)
-                                  ac_webrtc_instset=sse2
--- 
-2.50.1
-
diff --git a/pkgs/development/python-modules/sipsimple/pjsip-0002-RISC-V.patch b/pkgs/development/python-modules/sipsimple/pjsip-0002-RISC-V.patch
deleted file mode 100644
index 48cffcc0c375..000000000000
--- a/pkgs/development/python-modules/sipsimple/pjsip-0002-RISC-V.patch
+++ /dev/null
@@ -1,96 +0,0 @@
-From da5a961150fc20e48fb83ec3a279266600f47472 Mon Sep 17 00:00:00 2001
-From: Guoguo <16666742+imguoguo@users.noreply.github.com>
-Date: Tue, 12 Aug 2025 16:08:22 +0200
-Subject: [PATCH 2/3] Fix build failure on RISC-V architecture (#4173)
-
----
- aconfigure                               | 3 +++
- aconfigure.ac                            | 3 +++
- config.guess                             | 3 +++
- config.sub                               | 2 ++
- third_party/webrtc/src/webrtc/typedefs.h | 7 +++++++
- 5 files changed, 18 insertions(+)
-
-diff --git a/aconfigure b/aconfigure
-index eac120472..09cd7b901 100755
---- a/aconfigure
-+++ b/aconfigure
-@@ -9114,6 +9114,9 @@ $as_echo "Checking if libwebrtc is disabled...no" >&6; }
-                                  ac_webrtc_instset=neon
-                                  ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
-                                  ;;
-+                             riscv*)
-+                                 ac_webrtc_instset=generic
-+                                 ;;
-                              *)
-                                  ac_webrtc_instset=sse2
-                                  ;;
-diff --git a/aconfigure.ac b/aconfigure.ac
-index fc472c7de..81be8ed7b 100644
---- a/aconfigure.ac
-+++ b/aconfigure.ac
-@@ -2154,6 +2154,9 @@ AC_ARG_ENABLE(libwebrtc,
-                                      ac_webrtc_instset=generic
-                                  fi
-                                  ;;
-+                             riscv*)
-+                                 ac_webrtc_instset=generic
-+                                 ;;
-                              *)
-                                  ac_webrtc_instset=sse2
-                                  ;;
-diff --git a/config.guess b/config.guess
-index aa04f04bd..b6f948fdc 100755
---- a/config.guess
-+++ b/config.guess
-@@ -979,6 +979,9 @@ EOF
-     ppc:Linux:*:*)
- 	echo powerpc-unknown-linux-gnu
- 	exit ;;
-+    riscv32:Linux:*:* | riscv32be:Linux:*:* | riscv64:Linux:*:* | riscv64be:Linux:*:*)
-+	echo ${UNAME_MACHINE}-unknown-linux-gnu
-+	exit ;;
-     s390:Linux:*:* | s390x:Linux:*:*)
- 	echo ${UNAME_MACHINE}-ibm-linux
- 	exit ;;
-diff --git a/config.sub b/config.sub
-index a92e84680..3117281cb 100755
---- a/config.sub
-+++ b/config.sub
-@@ -304,6 +304,7 @@ case $basic_machine in
- 	| pdp10 | pdp11 | pj | pjl \
- 	| powerpc | powerpc64 | powerpc64le | powerpcle \
- 	| pyramid \
-+	| riscv | riscv32 | riscv32be | riscv64 | riscv64be \
- 	| rl78 | rx \
- 	| score \
- 	| sh | sh[1234] | sh[24]a | sh[24]aeb | sh[23]e | sh[34]eb | sheb | shbe | shle | sh[1234]le | sh3ele \
-@@ -419,6 +420,7 @@ case $basic_machine in
- 	| pdp10-* | pdp11-* | pj-* | pjl-* | pn-* | power-* \
- 	| powerpc-* | powerpc64-* | powerpc64le-* | powerpcle-* \
- 	| pyramid-* \
-+	| riscv-* | riscv32-* | riscv32be-* | riscv64-* | riscv64be-* \
- 	| rl78-* | romp-* | rs6000-* | rx-* \
- 	| sh-* | sh[1234]-* | sh[24]a-* | sh[24]aeb-* | sh[23]e-* | sh[34]eb-* | sheb-* | shbe-* \
- 	| shle-* | sh[1234]le-* | sh3ele-* | sh64-* | sh64le-* \
-diff --git a/third_party/webrtc/src/webrtc/typedefs.h b/third_party/webrtc/src/webrtc/typedefs.h
-index 3034c7e74..d8d9813fe 100644
---- a/third_party/webrtc/src/webrtc/typedefs.h
-+++ b/third_party/webrtc/src/webrtc/typedefs.h
-@@ -47,6 +47,13 @@
- #elif defined(__pnacl__)
- #define WEBRTC_ARCH_32_BITS
- #define WEBRTC_ARCH_LITTLE_ENDIAN
-+#elif defined(__riscv) || defined(__riscv__)
-+#define WEBRTC_ARCH_LITTLE_ENDIAN
-+#if __riscv_xlen == 64
-+#define WEBRTC_ARCH_64_BITS
-+#else
-+#define WEBRTC_ARCH_32_BITS
-+#endif
- #else
- #error Please add support for your architecture in typedefs.h
- #endif
--- 
-2.50.1
-
diff --git a/pkgs/development/python-modules/sipsimple/pjsip-0003-LoongArch64.patch b/pkgs/development/python-modules/sipsimple/pjsip-0003-LoongArch64.patch
deleted file mode 100644
index 8d8c2ca50f43..000000000000
--- a/pkgs/development/python-modules/sipsimple/pjsip-0003-LoongArch64.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 837d5d183588bfd42fc581a415714972f758b83d Mon Sep 17 00:00:00 2001
-From: xiaoxiaoafeifei <zhailiangliang@loongson.cn>
-Date: Tue, 12 Aug 2025 16:11:35 +0200
-Subject: [PATCH 3/3] Add support for the LoongArch64 architecture (#4386)
-
----
- aconfigure                               | 3 +++
- aconfigure.ac                            | 3 +++
- third_party/webrtc/src/webrtc/typedefs.h | 3 +++
- 3 files changed, 9 insertions(+)
-
-diff --git a/aconfigure b/aconfigure
-index 09cd7b901..d551e6338 100755
---- a/aconfigure
-+++ b/aconfigure
-@@ -9114,6 +9114,9 @@ $as_echo "Checking if libwebrtc is disabled...no" >&6; }
-                                  ac_webrtc_instset=neon
-                                  ac_webrtc_cflags="-DWEBRTC_ARCH_ARM64"
-                                  ;;
-+                             loongarch*)
-+                                 ac_webrtc_instset=generic
-+                                 ;;
-                              riscv*)
-                                  ac_webrtc_instset=generic
-                                  ;;
-diff --git a/aconfigure.ac b/aconfigure.ac
-index 81be8ed7b..cb4552ab5 100644
---- a/aconfigure.ac
-+++ b/aconfigure.ac
-@@ -2154,6 +2154,9 @@ AC_ARG_ENABLE(libwebrtc,
-                                      ac_webrtc_instset=generic
-                                  fi
-                                  ;;
-+                             loongarch*)
-+                                 ac_webrtc_instset=generic
-+                                 ;;
-                              riscv*)
-                                  ac_webrtc_instset=generic
-                                  ;;
-diff --git a/third_party/webrtc/src/webrtc/typedefs.h b/third_party/webrtc/src/webrtc/typedefs.h
-index d8d9813fe..2493f77cd 100644
---- a/third_party/webrtc/src/webrtc/typedefs.h
-+++ b/third_party/webrtc/src/webrtc/typedefs.h
-@@ -54,6 +54,9 @@
- #else
- #define WEBRTC_ARCH_32_BITS
- #endif
-+#elif defined(__loongarch64) || defined(__loongarch64__)
-+#define WEBRTC_ARCH_LITTLE_ENDIAN
-+#define WEBRTC_ARCH_64_BITS
- #else
- #error Please add support for your architecture in typedefs.h
- #endif
--- 
-2.50.1
-
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 64583a87d4f2..b091abc76855 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -436,6 +436,7 @@ mapAliases {
   sharkiqpy = throw "'sharkiqpy' has been renamed to/replaced by 'sharkiq'"; # Converted to throw 2025-10-29
   shippai = throw "shippai has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
   sip_4 = throw "'sip_4' has been renamed to/replaced by 'sip4'"; # Converted to throw 2025-10-29
+  sipsimple = lib.warnOnInstantiate "'sipsimple' has been renamed to 'python3-sipsimple' to fit upstream naming" python3-sipsimple; # added 2026-01-05
   slackclient = throw "'slackclient' has been renamed to/replaced by 'slack-sdk'"; # Converted to throw 2025-10-29
   smart_open = throw "'smart_open' has been renamed to/replaced by 'smart-open'"; # Converted to throw 2025-10-29
   smpp_pdu = throw "'smpp_pdu' has been renamed to/replaced by 'smpp-pdu'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b959bdb60d8..9cc5e1819a71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15475,6 +15475,8 @@ self: super: with self; {
 
   python3-saml = callPackage ../development/python-modules/python3-saml { };
 
+  python3-sipsimple = callPackage ../development/python-modules/python3-sipsimple { };
+
   pythondialog = callPackage ../development/python-modules/pythondialog { };
 
   pythonefl = callPackage ../development/python-modules/python-efl { };
@@ -17145,8 +17147,6 @@ self: super: with self; {
 
   siphashc = callPackage ../development/python-modules/siphashc { };
 
-  sipsimple = callPackage ../development/python-modules/sipsimple { };
-
   sipyco = callPackage ../development/python-modules/sipyco { };
 
   sirius = toPythonModule (
