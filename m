From: "averyv" <avery@averyv.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: move to pkgs/by-name
Date: Sun, 17 May 2026 10:58:41 +0000
Message-ID: <521223.patch.4120acbf8703@nixpkgs.nixlore.dev>
In-Reply-To: <521223@nixpkgs.nixlore.dev>
References: <521223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521223/commits/4120acbf870314f889eac5526c98d537bf2e491f
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mb/mbedtls/0001-fix-gcc14-build.patch     |  25 ++++
 pkgs/by-name/mb/mbedtls/4.nix                 |  15 +++
 pkgs/by-name/mb/mbedtls/generic.nix           | 107 ++++++++++++++++++
 pkgs/by-name/mb/mbedtls/package.nix           |  18 +++
 .../mbedtls/0001-fix-gcc14-build.patch        |  25 ----
 pkgs/development/libraries/mbedtls/3.nix      |  18 ---
 pkgs/development/libraries/mbedtls/4.nix      |  15 ---
 .../development/libraries/mbedtls/generic.nix | 107 ------------------
 pkgs/top-level/all-packages.nix               |   8 +-
 9 files changed, 171 insertions(+), 167 deletions(-)
 create mode 100644 pkgs/by-name/mb/mbedtls/0001-fix-gcc14-build.patch
 create mode 100644 pkgs/by-name/mb/mbedtls/4.nix
 create mode 100644 pkgs/by-name/mb/mbedtls/generic.nix
 create mode 100644 pkgs/by-name/mb/mbedtls/package.nix
 delete mode 100644 pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch
 delete mode 100644 pkgs/development/libraries/mbedtls/3.nix
 delete mode 100644 pkgs/development/libraries/mbedtls/4.nix
 delete mode 100644 pkgs/development/libraries/mbedtls/generic.nix

diff --git a/pkgs/by-name/mb/mbedtls/0001-fix-gcc14-build.patch b/pkgs/by-name/mb/mbedtls/0001-fix-gcc14-build.patch
new file mode 100644
index 000000000000..495e0f2e420e
--- /dev/null
+++ b/pkgs/by-name/mb/mbedtls/0001-fix-gcc14-build.patch
@@ -0,0 +1,25 @@
+From 4e49b690260e40bb16ae74a951ef3562a047cfe3 Mon Sep 17 00:00:00 2001
+From: azban <me@azban.net>
+Date: Mon, 13 Apr 2026 18:37:00 -0600
+Subject: [PATCH] fix gcc14 build
+
+---
+ core/tf_psa_crypto_common.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tf-psa-crypto/core/tf_psa_crypto_common.h b/tf-psa-crypto/core/tf_psa_crypto_common.h
+index 3aaf5c983..3e485d3d4 100644
+--- a/tf-psa-crypto/core/tf_psa_crypto_common.h
++++ b/tf-psa-crypto/core/tf_psa_crypto_common.h
+@@ -242,7 +242,7 @@ static inline void mbedtls_xor(unsigned char *r,
+         uint8x16_t x = veorq_u8(v1, v2);
+         vst1q_u8(r + i, x);
+     }
+-#if defined(__IAR_SYSTEMS_ICC__)
++#if defined(__IAR_SYSTEMS_ICC__) || (defined(MBEDTLS_COMPILER_IS_GCC) && MBEDTLS_GCC_VERSION >= 140100)
+     /* This if statement helps some compilers (e.g., IAR) optimise out the byte-by-byte tail case
+      * where n is a constant multiple of 16.
+      * For other compilers (e.g. recent gcc and clang) it makes no difference if n is a compile-time
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/mb/mbedtls/4.nix b/pkgs/by-name/mb/mbedtls/4.nix
new file mode 100644
index 000000000000..f49a6d54d403
--- /dev/null
+++ b/pkgs/by-name/mb/mbedtls/4.nix
@@ -0,0 +1,15 @@
+{ callPackage, fetchurl }:
+
+callPackage ./generic.nix {
+  version = "4.1.0";
+  hash = "sha256-TA1uka13So8URttw+JJVdKIL+IonkhIQSc0IfraXpIM=";
+
+  patches = [
+    # Fixes the build with GCC 14 on aarch64.
+    #
+    # See:
+    # * <https://github.com/openwrt/openwrt/pull/15479>
+    # * <https://github.com/Mbed-TLS/mbedtls/issues/9003>
+    ./0001-fix-gcc14-build.patch
+  ];
+}
diff --git a/pkgs/by-name/mb/mbedtls/generic.nix b/pkgs/by-name/mb/mbedtls/generic.nix
new file mode 100644
index 000000000000..fb3e445249a6
--- /dev/null
+++ b/pkgs/by-name/mb/mbedtls/generic.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  version,
+  hash,
+  patches ? [ ],
+  fetchFromGitHub,
+
+  cmake,
+  ninja,
+  perl, # Project uses Perl for scripting and testing
+  python3,
+  python3Packages,
+
+  enableThreading ? true, # Threading can be disabled to increase security https://tls.mbed.org/kb/development/thread-safety-and-multi-threading
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mbedtls";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Mbed-TLS";
+    repo = "mbedtls";
+    rev = "${pname}-${version}";
+    inherit hash;
+    # mbedtls >= 3.6.0 uses git submodules
+    fetchSubmodules = true;
+  };
+
+  inherit patches;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    perl
+    python3
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "4.0") [
+    python3Packages.jinja2
+    python3Packages.jsonschema
+  ];
+
+  strictDeps = true;
+
+  # trivialautovarinit on clang causes test failures
+  hardeningDisable = lib.optional stdenv.cc.isClang "trivialautovarinit";
+
+  postConfigure =
+    lib.optionalString (enableThreading && lib.versionOlder version "4.0") ''
+      perl scripts/config.pl set MBEDTLS_THREADING_C    # Threading abstraction layer
+      perl scripts/config.pl set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
+    ''
+    + lib.optionalString (enableThreading && lib.versionAtLeast version "4.0") ''
+      python scripts/config.py set MBEDTLS_THREADING_C    # Threading abstraction layer
+      python scripts/config.py set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
+    '';
+
+  cmakeFlags = [
+    "-DUSE_SHARED_MBEDTLS_LIBRARY=${if stdenv.hostPlatform.isStatic then "off" else "on"}"
+  ]
+  ++ lib.optionals (lib.versionOlder version "4.0") [
+    # Avoid a dependency on jsonschema and jinja2 by not generating source code
+    # using python. In releases, these generated files are already present in
+    # the repository and do not need to be regenerated. See:
+    # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
+
+    # This does not work out of the box on 4.1.0 and creates a significant amount of complexity to reproduce.
+    # Possible related issue: https://github.com/Mbed-TLS/mbedtls/issues/10678
+    "-DGEN_FILES=off"
+  ]
+  ++ lib.optionals stdenv.cc.isGNU [
+    # mbedtls widely uses a pattern of starting unions with an
+    # unsigned int dummy member, and then initializing those unions to
+    # { 0 }.  The problem with this is that it only initializes that
+    # first union member, so in the common case where the non-dummy
+    # members are larger than the dummy member, they will only be
+    # partially initialized since GCC 15[1].  Upstream has added
+    # ad-hoc memset calls to mitigate this issue, but initializers are
+    # also still widely used.  To avoid the risk of using
+    # uninitialized memory, force the compiler to zero all bits of
+    # unions, not just the first element, until upstream has a
+    # systemic fix in place[2].
+    #
+    # [1]: https://gcc.gnu.org/gcc-15/changes.html
+    # [2]: https://github.com/Mbed-TLS/mbedtls/issues/9885
+    "-DCMAKE_C_FLAGS=-fzero-init-padding-bits=unions"
+  ];
+
+  doCheck = true;
+
+  # Parallel checking causes test failures
+  # https://github.com/Mbed-TLS/mbedtls/issues/4980
+  enableParallelChecking = false;
+
+  meta = {
+    homepage = "https://www.trustedfirmware.org/projects/mbed-tls/";
+    changelog = "https://github.com/Mbed-TLS/mbedtls/blob/${pname}-${version}/ChangeLog";
+    description = "Portable cryptographic and TLS library, formerly known as PolarSSL";
+    license = [
+      lib.licenses.asl20 # or
+      lib.licenses.gpl2Plus
+    ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ raphaelr ];
+  };
+}
diff --git a/pkgs/by-name/mb/mbedtls/package.nix b/pkgs/by-name/mb/mbedtls/package.nix
new file mode 100644
index 000000000000..f9ddbfd83d82
--- /dev/null
+++ b/pkgs/by-name/mb/mbedtls/package.nix
@@ -0,0 +1,18 @@
+{ callPackage, fetchurl }:
+
+callPackage ./generic.nix {
+  version = "3.6.5";
+  hash = "sha256-CAMksh7i4mg5zVTYLB/SZWFVmgQBMhPnislLCD9j7+o=";
+
+  patches = [
+    # Fixes the build with GCC 14 on aarch64.
+    #
+    # See:
+    # * <https://github.com/openwrt/openwrt/pull/15479>
+    # * <https://github.com/Mbed-TLS/mbedtls/issues/9003>
+    (fetchurl {
+      url = "https://raw.githubusercontent.com/openwrt/openwrt/52b6c9247997e51a97f13bb9e94749bc34e2d52e/package/libs/mbedtls/patches/100-fix-gcc14-build.patch";
+      hash = "sha256-20bxGoUHkrOEungN3SamYKNgj95pM8IjbisNRh68Wlw=";
+    })
+  ];
+}
diff --git a/pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch b/pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch
deleted file mode 100644
index 495e0f2e420e..000000000000
--- a/pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 4e49b690260e40bb16ae74a951ef3562a047cfe3 Mon Sep 17 00:00:00 2001
-From: azban <me@azban.net>
-Date: Mon, 13 Apr 2026 18:37:00 -0600
-Subject: [PATCH] fix gcc14 build
-
----
- core/tf_psa_crypto_common.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tf-psa-crypto/core/tf_psa_crypto_common.h b/tf-psa-crypto/core/tf_psa_crypto_common.h
-index 3aaf5c983..3e485d3d4 100644
---- a/tf-psa-crypto/core/tf_psa_crypto_common.h
-+++ b/tf-psa-crypto/core/tf_psa_crypto_common.h
-@@ -242,7 +242,7 @@ static inline void mbedtls_xor(unsigned char *r,
-         uint8x16_t x = veorq_u8(v1, v2);
-         vst1q_u8(r + i, x);
-     }
--#if defined(__IAR_SYSTEMS_ICC__)
-+#if defined(__IAR_SYSTEMS_ICC__) || (defined(MBEDTLS_COMPILER_IS_GCC) && MBEDTLS_GCC_VERSION >= 140100)
-     /* This if statement helps some compilers (e.g., IAR) optimise out the byte-by-byte tail case
-      * where n is a constant multiple of 16.
-      * For other compilers (e.g. recent gcc and clang) it makes no difference if n is a compile-time
--- 
-2.51.2
-
diff --git a/pkgs/development/libraries/mbedtls/3.nix b/pkgs/development/libraries/mbedtls/3.nix
deleted file mode 100644
index f9ddbfd83d82..000000000000
--- a/pkgs/development/libraries/mbedtls/3.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ callPackage, fetchurl }:
-
-callPackage ./generic.nix {
-  version = "3.6.5";
-  hash = "sha256-CAMksh7i4mg5zVTYLB/SZWFVmgQBMhPnislLCD9j7+o=";
-
-  patches = [
-    # Fixes the build with GCC 14 on aarch64.
-    #
-    # See:
-    # * <https://github.com/openwrt/openwrt/pull/15479>
-    # * <https://github.com/Mbed-TLS/mbedtls/issues/9003>
-    (fetchurl {
-      url = "https://raw.githubusercontent.com/openwrt/openwrt/52b6c9247997e51a97f13bb9e94749bc34e2d52e/package/libs/mbedtls/patches/100-fix-gcc14-build.patch";
-      hash = "sha256-20bxGoUHkrOEungN3SamYKNgj95pM8IjbisNRh68Wlw=";
-    })
-  ];
-}
diff --git a/pkgs/development/libraries/mbedtls/4.nix b/pkgs/development/libraries/mbedtls/4.nix
deleted file mode 100644
index f49a6d54d403..000000000000
--- a/pkgs/development/libraries/mbedtls/4.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ callPackage, fetchurl }:
-
-callPackage ./generic.nix {
-  version = "4.1.0";
-  hash = "sha256-TA1uka13So8URttw+JJVdKIL+IonkhIQSc0IfraXpIM=";
-
-  patches = [
-    # Fixes the build with GCC 14 on aarch64.
-    #
-    # See:
-    # * <https://github.com/openwrt/openwrt/pull/15479>
-    # * <https://github.com/Mbed-TLS/mbedtls/issues/9003>
-    ./0001-fix-gcc14-build.patch
-  ];
-}
diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
deleted file mode 100644
index fb3e445249a6..000000000000
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  version,
-  hash,
-  patches ? [ ],
-  fetchFromGitHub,
-
-  cmake,
-  ninja,
-  perl, # Project uses Perl for scripting and testing
-  python3,
-  python3Packages,
-
-  enableThreading ? true, # Threading can be disabled to increase security https://tls.mbed.org/kb/development/thread-safety-and-multi-threading
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mbedtls";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "Mbed-TLS";
-    repo = "mbedtls";
-    rev = "${pname}-${version}";
-    inherit hash;
-    # mbedtls >= 3.6.0 uses git submodules
-    fetchSubmodules = true;
-  };
-
-  inherit patches;
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    perl
-    python3
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "4.0") [
-    python3Packages.jinja2
-    python3Packages.jsonschema
-  ];
-
-  strictDeps = true;
-
-  # trivialautovarinit on clang causes test failures
-  hardeningDisable = lib.optional stdenv.cc.isClang "trivialautovarinit";
-
-  postConfigure =
-    lib.optionalString (enableThreading && lib.versionOlder version "4.0") ''
-      perl scripts/config.pl set MBEDTLS_THREADING_C    # Threading abstraction layer
-      perl scripts/config.pl set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
-    ''
-    + lib.optionalString (enableThreading && lib.versionAtLeast version "4.0") ''
-      python scripts/config.py set MBEDTLS_THREADING_C    # Threading abstraction layer
-      python scripts/config.py set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
-    '';
-
-  cmakeFlags = [
-    "-DUSE_SHARED_MBEDTLS_LIBRARY=${if stdenv.hostPlatform.isStatic then "off" else "on"}"
-  ]
-  ++ lib.optionals (lib.versionOlder version "4.0") [
-    # Avoid a dependency on jsonschema and jinja2 by not generating source code
-    # using python. In releases, these generated files are already present in
-    # the repository and do not need to be regenerated. See:
-    # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
-
-    # This does not work out of the box on 4.1.0 and creates a significant amount of complexity to reproduce.
-    # Possible related issue: https://github.com/Mbed-TLS/mbedtls/issues/10678
-    "-DGEN_FILES=off"
-  ]
-  ++ lib.optionals stdenv.cc.isGNU [
-    # mbedtls widely uses a pattern of starting unions with an
-    # unsigned int dummy member, and then initializing those unions to
-    # { 0 }.  The problem with this is that it only initializes that
-    # first union member, so in the common case where the non-dummy
-    # members are larger than the dummy member, they will only be
-    # partially initialized since GCC 15[1].  Upstream has added
-    # ad-hoc memset calls to mitigate this issue, but initializers are
-    # also still widely used.  To avoid the risk of using
-    # uninitialized memory, force the compiler to zero all bits of
-    # unions, not just the first element, until upstream has a
-    # systemic fix in place[2].
-    #
-    # [1]: https://gcc.gnu.org/gcc-15/changes.html
-    # [2]: https://github.com/Mbed-TLS/mbedtls/issues/9885
-    "-DCMAKE_C_FLAGS=-fzero-init-padding-bits=unions"
-  ];
-
-  doCheck = true;
-
-  # Parallel checking causes test failures
-  # https://github.com/Mbed-TLS/mbedtls/issues/4980
-  enableParallelChecking = false;
-
-  meta = {
-    homepage = "https://www.trustedfirmware.org/projects/mbed-tls/";
-    changelog = "https://github.com/Mbed-TLS/mbedtls/blob/${pname}-${version}/ChangeLog";
-    description = "Portable cryptographic and TLS library, formerly known as PolarSSL";
-    license = [
-      lib.licenses.asl20 # or
-      lib.licenses.gpl2Plus
-    ];
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ raphaelr ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 575126104961..94c2bae770dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6750,8 +6750,12 @@ with pkgs;
     )
       haskellPackages.matterhorn;
 
-  mbedtls = callPackage ../development/libraries/mbedtls/3.nix { };
-  mbedtls_4 = callPackage ../development/libraries/mbedtls/4.nix { };
+  inherit
+    ({
+      mbedtls_4 = callPackage ../by-name/mb/mbedtls/4.nix { };
+    })
+    mbedtls_4
+    ;
 
   simple-dftd3 = callPackage ../development/libraries/science/chemistry/simple-dftd3 { };
 
