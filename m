From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: move to by-name
Date: Sat, 31 Oct 2026 10:35:45 +0000
Message-ID: <581330.patch.7a67e2c95c4a@nixpkgs.nixlore.dev>
In-Reply-To: <581330@nixpkgs.nixlore.dev>
References: <581330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581330/commits/7a67e2c95c4a711af1a22be43e29acee15867ab2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dropped `buildPackages` part - I don't think it's needed.
We normally put autoreconfHook into nativeBuildInputs without any other tweaks.
---
 .../tp/tpm2-tss/no-dynamic-loader-path.patch  | 481 ++++++++++++++++++
 pkgs/by-name/tp/tpm2-tss/package.nix          | 173 +++++++
 .../libraries/tpm2-tss/default.nix            | 173 -------
 .../tpm2-tss/no-dynamic-loader-path.patch     | 481 ------------------
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 654 insertions(+), 658 deletions(-)
 create mode 100644 pkgs/by-name/tp/tpm2-tss/no-dynamic-loader-path.patch
 create mode 100644 pkgs/by-name/tp/tpm2-tss/package.nix
 delete mode 100644 pkgs/development/libraries/tpm2-tss/default.nix
 delete mode 100644 pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch

diff --git a/pkgs/by-name/tp/tpm2-tss/no-dynamic-loader-path.patch b/pkgs/by-name/tp/tpm2-tss/no-dynamic-loader-path.patch
new file mode 100644
index 000000000000..a2eedd60a937
--- /dev/null
+++ b/pkgs/by-name/tp/tpm2-tss/no-dynamic-loader-path.patch
@@ -0,0 +1,481 @@
+--- a/src/tss2-tcti/tctildr-dl.c
++++ b/src/tss2-tcti/tctildr-dl.c
+@@ -84,14 +84,24 @@
+     const char *formats[] = {
+         /* <name> */
+         "%s",
++        /* <name> */
++        "@PREFIX@" "%s",
+         /* libtss2-tcti-<name>.so.0 */
+         FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX_0,
++        /* libtss2-tcti-<name>.so.0 */
++        "@PREFIX@" FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX_0,
+         /* libtss2-tcti-<name>.so */
+         FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX,
++        /* libtss2-tcti-<name>.so */
++        "@PREFIX@" FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX,
+         /* libtss2-<name>.so.0 */
+         FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX_0,
++        /* libtss2-<name>.so.0 */
++        "@PREFIX@" FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX_0,
+         /* libtss2-<name>.so */
+         FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX,
++        /* libtss2-<name>.so */
++        "@PREFIX@" FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX,
+     };
+ 
+     if (handle == NULL) {
+--- a/test/unit/tctildr-dl.c
++++ b/test/unit/tctildr-dl.c
+@@ -153,6 +153,9 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -170,10 +173,16 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -191,14 +200,23 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_C);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_D);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -216,18 +234,30 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_C);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_D);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_D);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_E);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -265,22 +295,37 @@
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -306,22 +351,37 @@
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -463,120 +523,225 @@
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     /* Skip over libtss2-tcti-tabrmd.so */
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-tabrmd.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-tabrmd.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-tabrmd.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-tabrmd.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-tabrmd.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     /* Skip over libtss2-tcti-device.so, /dev/tpmrm0 */
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     /* Skip over libtss2-tcti-device.so, /dev/tpm0 */
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     /* Skip over libtss2-tcti-device.so, /dev/tcm0 */
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     /* Skip over libtss2-tcti-swtpm.so */
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-swtpm.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-swtpm.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-swtpm.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-swtpm.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-swtpm.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-swtpm.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-swtpm.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-swtpm.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-swtpm.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-swtpm.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     /* Skip over libtss2-tcti-mssim.so */
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-mssim.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-mssim.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-mssim.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-mssim.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-mssim.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-mssim.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-mssim.so.0.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-mssim.so.0.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-mssim.so.0.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-mssim.so.0.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     TSS2_RC            r;
+     TSS2_TCTI_CONTEXT *tcti;
+@@ -597,18 +762,33 @@
+     expect_string(__wrap_dlopen, filename, "foo");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "foo");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-foo.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-foo.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     TSS2_RC rc = info_from_name("foo", &info, &data);
+     assert_int_equal(rc, TSS2_TCTI_RC_NOT_SUPPORTED);
+@@ -719,18 +899,33 @@
+     expect_string(__wrap_dlopen, filename, "foo");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "foo");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-foo.so.0");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so.0");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+     expect_string(__wrap_dlopen, filename, "libtss2-foo.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+     will_return(__wrap_dlopen, NULL);
++    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so");
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
++    will_return(__wrap_dlopen, NULL);
+ 
+     TSS2_RC rc = tctildr_get_info("foo", &info, &data);
+     assert_int_equal(rc, TSS2_TCTI_RC_NOT_SUPPORTED);
diff --git a/pkgs/by-name/tp/tpm2-tss/package.nix b/pkgs/by-name/tp/tpm2-tss/package.nix
new file mode 100644
index 000000000000..49ce25505438
--- /dev/null
+++ b/pkgs/by-name/tp/tpm2-tss/package.nix
@@ -0,0 +1,173 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook269,
+  autoconf-archive,
+  pkg-config,
+  doxygen,
+  perl,
+  openssl,
+  json_c,
+  curl,
+  cmocka,
+  uthash,
+  swtpm,
+  iproute2,
+  procps,
+  which,
+  libuuid,
+  libtpms,
+}:
+let
+  # Avoid a circular dependency on Linux systems (systemd depends on tpm2-tss,
+  # tpm2-tss tests depend on procps, procps depends on systemd by default). This
+  # needs to be conditional based on isLinux because procps for other systems
+  # might not support the withSystemd option.
+  procpsWithoutSystemd = procps.override { withSystemd = false; };
+  procps_pkg = if stdenv.hostPlatform.isLinux then procpsWithoutSystemd else procps;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tpm2-tss";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "tpm2-software";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-MNrVKoA2sW3wKaQsq27UtakzdKmfirtDCoPWu0EEndw=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook269
+    autoconf-archive
+    pkg-config
+    doxygen
+    perl
+  ];
+
+  buildInputs = [
+    openssl
+    json_c
+    curl
+    uthash
+    libuuid
+    libtpms
+  ]
+  # cmocka is checked in the configure script
+  # when unit and/or integration testing is enabled
+  # cmocka doesn't build with pkgsStatic, and we don't need it anyway
+  # when tests are not run
+  ++ lib.optional finalAttrs.doInstallCheck cmocka;
+
+  nativeInstallCheckInputs = lib.optionals finalAttrs.doInstallCheck [
+    cmocka
+    which
+    openssl
+    procps_pkg
+    iproute2
+    swtpm
+  ];
+
+  strictDeps = true;
+  preAutoreconf = "./bootstrap";
+
+  enableParallelBuilding = true;
+
+  patches = [
+    # Do not rely on dynamic loader path
+    # TCTI loader relies on dlopen(), this patch prefixes all calls with the output directory
+    ./no-dynamic-loader-path.patch
+  ];
+
+  postPatch = ''
+    patchShebangs script
+    substituteInPlace src/tss2-tcti/tctildr-dl.c \
+      --replace-fail '@PREFIX@' $out/lib/
+    substituteInPlace ./test/unit/tctildr-dl.c \
+      --replace-fail '@PREFIX@' $out/lib/
+    substituteInPlace ./bootstrap \
+      --replace-fail 'git describe --tags --always --dirty' 'echo "${finalAttrs.version}"'
+    for src in src/tss2-tcti/tcti-libtpms.c test/unit/tcti-libtpms.c; do
+      substituteInPlace "$src" \
+        --replace-fail '"libtpms.so"' '"${libtpms.out}/lib/libtpms.so"' \
+        --replace-fail '"libtpms.so.0"' '"${libtpms.out}/lib/libtpms.so.0"'
+    done
+    substituteInPlace src/tss2-fapi/ifapi_config.c \
+      --replace-fail 'SYSCONFDIR' '"/etc"'
+  ''
+  # tcti tests rely on mocking function calls, which appears not to be supported
+  # on clang
+  + lib.optionalString stdenv.cc.isClang ''
+    sed -i '/TESTS_UNIT / {
+      /test\/unit\/tcti-swtpm/d;
+      /test\/unit\/tcti-mssim/d;
+      /test\/unit\/tcti-device/d
+    }' Makefile-test.am
+  '';
+
+  configureFlags =
+    lib.optionals finalAttrs.doInstallCheck [
+      "--enable-unit"
+      "--enable-integration"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # sys/prctl.h required
+      "--disable-tcti-cmd"
+      # uchar.h required
+      "--disable-fapi"
+      "--disable-policy"
+      # uses fallocate
+      "--disable-tcti-libtpms"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isStatic [
+      "--enable-nodl"
+    ];
+
+  postInstall = ''
+    # Do not install the upstream udev rules, they rely on specific
+    # users/groups which aren't guaranteed to exist on the system.
+    rm -R $out/lib/udev
+
+    mkdir -p $out/etc/tpm2-tss
+
+    # write fapi-config suitable for testing
+    cat > $out/etc/tpm2-tss/fapi-config-test.json <<EOF
+    {
+      "profile_dir": "${placeholder "out"}/etc/tpm2-tss/fapi-profiles/",
+      "system_pcrs" : []
+    }
+    EOF
+  '';
+
+  doCheck = false;
+  doInstallCheck =
+    stdenv.buildPlatform.canExecute stdenv.hostPlatform
+    && !stdenv.hostPlatform.isDarwin
+    # Tests rely on mocking, which can't work with static libs.
+    && !stdenv.hostPlatform.isStatic
+    # swtpm does not build on 32-bit targets
+    && !stdenv.hostPlatform.is32bit;
+  # Since we rewrote the load path in the dynamic loader for the TCTI
+  # The various tcti implementation should be placed in their target directory
+  # before we could run tests, so we make turn checkPhase into installCheckPhase
+  installCheckTarget = "check";
+
+  meta = {
+    description = "OSS implementation of the TCG TPM2 Software Stack (TSS2)";
+    homepage = "https://github.com/tpm2-software/tpm2-tss";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      baloo
+      scottstephens
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
deleted file mode 100644
index 2ce11dcab64b..000000000000
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ /dev/null
@@ -1,173 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  autoconf-archive,
-  pkg-config,
-  doxygen,
-  perl,
-  openssl,
-  json_c,
-  curl,
-  cmocka,
-  uthash,
-  swtpm,
-  iproute2,
-  procps,
-  which,
-  libuuid,
-  libtpms,
-}:
-let
-  # Avoid a circular dependency on Linux systems (systemd depends on tpm2-tss,
-  # tpm2-tss tests depend on procps, procps depends on systemd by default). This
-  # needs to be conditional based on isLinux because procps for other systems
-  # might not support the withSystemd option.
-  procpsWithoutSystemd = procps.override { withSystemd = false; };
-  procps_pkg = if stdenv.hostPlatform.isLinux then procpsWithoutSystemd else procps;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tpm2-tss";
-  version = "4.2.0";
-
-  src = fetchFromGitHub {
-    owner = "tpm2-software";
-    repo = finalAttrs.pname;
-    rev = finalAttrs.version;
-    hash = "sha256-MNrVKoA2sW3wKaQsq27UtakzdKmfirtDCoPWu0EEndw=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkg-config
-    doxygen
-    perl
-  ];
-
-  buildInputs = [
-    openssl
-    json_c
-    curl
-    uthash
-    libuuid
-    libtpms
-  ]
-  # cmocka is checked in the configure script
-  # when unit and/or integration testing is enabled
-  # cmocka doesn't build with pkgsStatic, and we don't need it anyway
-  # when tests are not run
-  ++ lib.optional finalAttrs.doInstallCheck cmocka;
-
-  nativeInstallCheckInputs = lib.optionals finalAttrs.doInstallCheck [
-    cmocka
-    which
-    openssl
-    procps_pkg
-    iproute2
-    swtpm
-  ];
-
-  strictDeps = true;
-  preAutoreconf = "./bootstrap";
-
-  enableParallelBuilding = true;
-
-  patches = [
-    # Do not rely on dynamic loader path
-    # TCTI loader relies on dlopen(), this patch prefixes all calls with the output directory
-    ./no-dynamic-loader-path.patch
-  ];
-
-  postPatch = ''
-    patchShebangs script
-    substituteInPlace src/tss2-tcti/tctildr-dl.c \
-      --replace-fail '@PREFIX@' $out/lib/
-    substituteInPlace ./test/unit/tctildr-dl.c \
-      --replace-fail '@PREFIX@' $out/lib/
-    substituteInPlace ./bootstrap \
-      --replace-fail 'git describe --tags --always --dirty' 'echo "${finalAttrs.version}"'
-    for src in src/tss2-tcti/tcti-libtpms.c test/unit/tcti-libtpms.c; do
-      substituteInPlace "$src" \
-        --replace-fail '"libtpms.so"' '"${libtpms.out}/lib/libtpms.so"' \
-        --replace-fail '"libtpms.so.0"' '"${libtpms.out}/lib/libtpms.so.0"'
-    done
-    substituteInPlace src/tss2-fapi/ifapi_config.c \
-      --replace-fail 'SYSCONFDIR' '"/etc"'
-  ''
-  # tcti tests rely on mocking function calls, which appears not to be supported
-  # on clang
-  + lib.optionalString stdenv.cc.isClang ''
-    sed -i '/TESTS_UNIT / {
-      /test\/unit\/tcti-swtpm/d;
-      /test\/unit\/tcti-mssim/d;
-      /test\/unit\/tcti-device/d
-    }' Makefile-test.am
-  '';
-
-  configureFlags =
-    lib.optionals finalAttrs.doInstallCheck [
-      "--enable-unit"
-      "--enable-integration"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # sys/prctl.h required
-      "--disable-tcti-cmd"
-      # uchar.h required
-      "--disable-fapi"
-      "--disable-policy"
-      # uses fallocate
-      "--disable-tcti-libtpms"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isStatic [
-      "--enable-nodl"
-    ];
-
-  postInstall = ''
-    # Do not install the upstream udev rules, they rely on specific
-    # users/groups which aren't guaranteed to exist on the system.
-    rm -R $out/lib/udev
-
-    mkdir -p $out/etc/tpm2-tss
-
-    # write fapi-config suitable for testing
-    cat > $out/etc/tpm2-tss/fapi-config-test.json <<EOF
-    {
-      "profile_dir": "${placeholder "out"}/etc/tpm2-tss/fapi-profiles/",
-      "system_pcrs" : []
-    }
-    EOF
-  '';
-
-  doCheck = false;
-  doInstallCheck =
-    stdenv.buildPlatform.canExecute stdenv.hostPlatform
-    && !stdenv.hostPlatform.isDarwin
-    # Tests rely on mocking, which can't work with static libs.
-    && !stdenv.hostPlatform.isStatic
-    # swtpm does not build on 32-bit targets
-    && !stdenv.hostPlatform.is32bit;
-  # Since we rewrote the load path in the dynamic loader for the TCTI
-  # The various tcti implementation should be placed in their target directory
-  # before we could run tests, so we make turn checkPhase into installCheckPhase
-  installCheckTarget = "check";
-
-  meta = {
-    description = "OSS implementation of the TCG TPM2 Software Stack (TSS2)";
-    homepage = "https://github.com/tpm2-software/tpm2-tss";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      baloo
-      scottstephens
-    ];
-  };
-})
diff --git a/pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch b/pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch
deleted file mode 100644
index a2eedd60a937..000000000000
--- a/pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch
+++ /dev/null
@@ -1,481 +0,0 @@
---- a/src/tss2-tcti/tctildr-dl.c
-+++ b/src/tss2-tcti/tctildr-dl.c
-@@ -84,14 +84,24 @@
-     const char *formats[] = {
-         /* <name> */
-         "%s",
-+        /* <name> */
-+        "@PREFIX@" "%s",
-         /* libtss2-tcti-<name>.so.0 */
-         FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX_0,
-+        /* libtss2-tcti-<name>.so.0 */
-+        "@PREFIX@" FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX_0,
-         /* libtss2-tcti-<name>.so */
-         FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX,
-+        /* libtss2-tcti-<name>.so */
-+        "@PREFIX@" FMT_TCTI_PREFIX "%s" FMT_LIB_SUFFIX,
-         /* libtss2-<name>.so.0 */
-         FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX_0,
-+        /* libtss2-<name>.so.0 */
-+        "@PREFIX@" FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX_0,
-         /* libtss2-<name>.so */
-         FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX,
-+        /* libtss2-<name>.so */
-+        "@PREFIX@" FMT_TSS_PREFIX "%s" FMT_LIB_SUFFIX,
-     };
- 
-     if (handle == NULL) {
---- a/test/unit/tctildr-dl.c
-+++ b/test/unit/tctildr-dl.c
-@@ -153,6 +153,9 @@
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-@@ -170,10 +173,16 @@
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-@@ -191,14 +200,23 @@
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_C);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_D);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-@@ -216,18 +234,30 @@
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_C);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_D);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_D);
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_E);
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-@@ -265,22 +295,37 @@
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-@@ -306,22 +351,37 @@
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-@@ -463,120 +523,225 @@
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     /* Skip over libtss2-tcti-tabrmd.so */
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-tabrmd.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-tabrmd.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-tabrmd.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-tabrmd.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-tabrmd.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     /* Skip over libtss2-tcti-device.so, /dev/tpmrm0 */
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     /* Skip over libtss2-tcti-device.so, /dev/tpm0 */
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     /* Skip over libtss2-tcti-device.so, /dev/tcm0 */
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     /* Skip over libtss2-tcti-swtpm.so */
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-swtpm.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-swtpm.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-swtpm.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-swtpm.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-swtpm.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-swtpm.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-swtpm.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-swtpm.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-swtpm.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-swtpm.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     /* Skip over libtss2-tcti-mssim.so */
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-mssim.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-mssim.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-mssim.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-mssim.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-mssim.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-mssim.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-mssim.so.0.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-mssim.so.0.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-mssim.so.0.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-mssim.so.0.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     TSS2_RC            r;
-     TSS2_TCTI_CONTEXT *tcti;
-@@ -597,18 +762,33 @@
-     expect_string(__wrap_dlopen, filename, "foo");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "foo");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-foo.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-foo.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     TSS2_RC rc = info_from_name("foo", &info, &data);
-     assert_int_equal(rc, TSS2_TCTI_RC_NOT_SUPPORTED);
-@@ -719,18 +899,33 @@
-     expect_string(__wrap_dlopen, filename, "foo");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "foo");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-foo.so.0");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so.0");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
-     expect_string(__wrap_dlopen, filename, "libtss2-foo.so");
-     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, NULL);
-+    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so");
-+    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
-+    will_return(__wrap_dlopen, NULL);
- 
-     TSS2_RC rc = tctildr_get_info("foo", &info, &data);
-     assert_int_equal(rc, TSS2_TCTI_RC_NOT_SUPPORTED);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf425cfddd5f..ca4203843387 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6456,10 +6456,6 @@ with pkgs;
     tk-9_1
     ;
 
-  tpm2-tss = callPackage ../development/libraries/tpm2-tss {
-    autoreconfHook = buildPackages.autoreconfHook269;
-  };
-
   unixodbcDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers { });
 
   valeStyles = recurseIntoAttrs (callPackages ../by-name/va/vale/styles.nix { });
