From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls_4: init at 4.1.0
Date: Thu, 07 May 2026 15:28:28 +0000
Message-ID: <517727.patch.3109eba3db71@nixpkgs.nixlore.dev>
In-Reply-To: <517727@nixpkgs.nixlore.dev>
References: <517727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517727/commits/3109eba3db71247953e96f1a51b693e2dd3b07c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 994d0c7ec6cb676b9486d6f5f605d0a89ea3245b)
---
 .../mbedtls/0001-fix-gcc14-build.patch        | 25 +++++++++++++++++++
 pkgs/development/libraries/mbedtls/4.nix      | 15 +++++++++++
 .../development/libraries/mbedtls/generic.nix | 24 ++++++++++++++----
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 60 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch
 create mode 100644 pkgs/development/libraries/mbedtls/4.nix

diff --git a/pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch b/pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch
new file mode 100644
index 000000000000..495e0f2e420e
--- /dev/null
+++ b/pkgs/development/libraries/mbedtls/0001-fix-gcc14-build.patch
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
diff --git a/pkgs/development/libraries/mbedtls/4.nix b/pkgs/development/libraries/mbedtls/4.nix
new file mode 100644
index 000000000000..f49a6d54d403
--- /dev/null
+++ b/pkgs/development/libraries/mbedtls/4.nix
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
diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index 05e42594795a..a3821a6cb589 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -10,6 +10,7 @@
   ninja,
   perl, # Project uses Perl for scripting and testing
   python3,
+  python3Packages,
 
   enableThreading ? true, # Threading can be disabled to increase security https://tls.mbed.org/kb/development/thread-safety-and-multi-threading
 }:
@@ -34,6 +35,10 @@ stdenv.mkDerivation rec {
     ninja
     perl
     python3
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "4.0") [
+    python3Packages.jinja2
+    python3Packages.jsonschema
   ];
 
   strictDeps = true;
@@ -41,18 +46,27 @@ stdenv.mkDerivation rec {
   # trivialautovarinit on clang causes test failures
   hardeningDisable = lib.optional stdenv.cc.isClang "trivialautovarinit";
 
-  postConfigure = lib.optionalString enableThreading ''
-    perl scripts/config.pl set MBEDTLS_THREADING_C    # Threading abstraction layer
-    perl scripts/config.pl set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
-  '';
+  postConfigure =
+    lib.optionalString (enableThreading && lib.versionOlder version "4.0") ''
+      perl scripts/config.pl set MBEDTLS_THREADING_C    # Threading abstraction layer
+      perl scripts/config.pl set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
+    ''
+    + lib.optionalString (enableThreading && lib.versionAtLeast version "4.0") ''
+      python scripts/config.py set MBEDTLS_THREADING_C    # Threading abstraction layer
+      python scripts/config.py set MBEDTLS_THREADING_PTHREAD    # POSIX thread wrapper layer for the threading layer.
+    '';
 
   cmakeFlags = [
     "-DUSE_SHARED_MBEDTLS_LIBRARY=${if stdenv.hostPlatform.isStatic then "off" else "on"}"
-
+  ]
+  ++ lib.optionals (lib.versionOlder version "4.0") [
     # Avoid a dependency on jsonschema and jinja2 by not generating source code
     # using python. In releases, these generated files are already present in
     # the repository and do not need to be regenerated. See:
     # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
+
+    # This does not work out of the box on 4.1.0 and creates a significant amount of complexity to reproduce.
+    # Possible related issue: https://github.com/Mbed-TLS/mbedtls/issues/10678
     "-DGEN_FILES=off"
   ]
   ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "15.0") [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da216b62af90..5dfd3269191c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7972,6 +7972,7 @@ with pkgs;
 
   mbedtls_2 = callPackage ../development/libraries/mbedtls/2.nix { };
   mbedtls = callPackage ../development/libraries/mbedtls/3.nix { };
+  mbedtls_4 = callPackage ../development/libraries/mbedtls/4.nix { };
 
   mergerfs = callPackage ../tools/filesystems/mergerfs { };
 
