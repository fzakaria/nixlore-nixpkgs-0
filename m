From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: 4.1.3 -> 4.2.0
Date: Wed, 29 Jul 2026 12:51:52 +0000
Message-ID: <547078.patch.0a42978653d4@nixpkgs.nixlore.dev>
In-Reply-To: <547078@nixpkgs.nixlore.dev>
References: <547078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547078/commits/0a42978653d4835e34eea806f1f63f3846af0432
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump due to security fixes:
https://github.com/tpm2-software/tpm2-tss/releases/tag/4.2.0

Adapted patches and removed already upstream ones.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
(cherry picked from commit 86293d257ea2526d3ff57cf1e1cb2707d118b61f)
---
 .../libraries/tpm2-tss/default.nix            |  20 +-
 .../tpm2-tss/no-dynamic-loader-path.patch     | 378 ++++++++----------
 .../libraries/tpm2-tss/no-shadow.patch        |  16 -
 3 files changed, 179 insertions(+), 235 deletions(-)
 delete mode 100644 pkgs/development/libraries/tpm2-tss/no-shadow.patch

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index b4bce91d0878..3b5832e3e3cf 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tpm2-tss";
-  version = "4.1.3";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "tpm2-software";
     repo = finalAttrs.pname;
     rev = finalAttrs.version;
-    hash = "sha256-BP28utEUI9g1VNv3lCXuiKrDtEImFQxxZfIjLiE3Wr8=";
+    hash = "sha256-MNrVKoA2sW3wKaQsq27UtakzdKmfirtDCoPWu0EEndw=";
   };
 
   outputs = [
@@ -87,17 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Do not rely on dynamic loader path
     # TCTI loader relies on dlopen(), this patch prefixes all calls with the output directory
     ./no-dynamic-loader-path.patch
-
-    # Configure script expects tools from shadow (e.g. useradd) but they are
-    # actually optional (and we can’t use them in Nix sandbox anyway). Make the
-    # check in configure.ac a warning instead of an error so that we can run
-    # configure phase on platforms that don’t have shadow package (e.g. macOS).
-    # Note that *on platforms* does not mean *for platform* i.e. this is for
-    # cross-compilation, tpm2-tss does not support macOS, see upstream issue:
-    # https://github.com/tpm2-software/tpm2-tss/issues/2629
-    # See also
-    # https://github.com/tpm2-software/tpm2-tss/blob/6c46325b466f35d40c2ed1043bfdfcfb8a367a34/Makefile.am#L880-L898
-    ./no-shadow.patch
   ];
 
   postPatch = ''
@@ -115,11 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     done
     substituteInPlace src/tss2-fapi/ifapi_config.c \
       --replace-fail 'SYSCONFDIR' '"/etc"'
-
-    # https://github.com/tpm2-software/tpm2-tss/pull/3041
-    substituteInPlace test/unit/tcti-libtpms.c \
-      --replace-fail 'check_expected_ptr(st);' 'check_expected(st);' \
-      --replace-fail 'check_expected_ptr(buf_len);' 'check_expected(buf_len);'
   ''
   # tcti tests rely on mocking function calls, which appears not to be supported
   # on clang
diff --git a/pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch b/pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch
index fcbfaca299fd..a2eedd60a937 100644
--- a/pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch
+++ b/pkgs/development/libraries/tpm2-tss/no-dynamic-loader-path.patch
@@ -1,8 +1,6 @@
-diff --git a/src/tss2-tcti/tctildr-dl.c b/src/tss2-tcti/tctildr-dl.c
-index d26219d2..92d2b6a3 100644
 --- a/src/tss2-tcti/tctildr-dl.c
 +++ b/src/tss2-tcti/tctildr-dl.c
-@@ -88,14 +88,24 @@ handle_from_name(const char *file,
+@@ -84,14 +84,24 @@
      const char *formats[] = {
          /* <name> */
          "%s",
@@ -27,479 +25,457 @@ index d26219d2..92d2b6a3 100644
      };
  
      if (handle == NULL) {
-diff --git a/test/unit/tctildr-dl.c b/test/unit/tctildr-dl.c
-index 135e1b14..7d654d1f 100644
 --- a/test/unit/tctildr-dl.c
 +++ b/test/unit/tctildr-dl.c
-@@ -168,6 +168,10 @@ test_handle_from_name_second_dlopen_success (void **state)
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -153,6 +153,9 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, TEST_HANDLE);
-@@ -186,10 +190,18 @@ test_handle_from_name_third_dlopen_success (void **state)
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -170,10 +173,16 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, TEST_HANDLE);
-@@ -208,14 +220,26 @@ test_handle_from_name_fourth_dlopen_success (void **state)
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -191,14 +200,23 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_C);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_D);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, TEST_HANDLE);
-@@ -234,18 +258,34 @@ test_handle_from_name_fifth_dlopen_success (void **state)
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -216,18 +234,30 @@
+     expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_A);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_A);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_B);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_B);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_C);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_C);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_D);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" TEST_TCTI_TRY_D);
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, TEST_TCTI_TRY_E);
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, TEST_HANDLE);
-@@ -281,22 +321,42 @@ test_get_info_default_success (void **state)
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -265,22 +295,37 @@
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, HANDLE);
-@@ -321,22 +381,42 @@ test_get_info_default_info_fail (void **state)
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -306,22 +351,37 @@
+     expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
- 
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
-+
+ 
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
-     will_return(__wrap_dlopen, HANDLE);
-@@ -483,120 +563,225 @@ test_tcti_fail_all (void **state)
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
+@@ -463,120 +523,225 @@
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-default.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-default.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-default.so.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-default.so.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-default.so.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-default.so.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
      /* Skip over libtss2-tcti-tabrmd.so */
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-tabrmd.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-tabrmd.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-tabrmd.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-tabrmd.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-tabrmd.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-tabrmd.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-tabrmd.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
      /* Skip over libtss2-tcti-device.so, /dev/tpmrm0 */
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
      /* Skip over libtss2-tcti-device.so, /dev/tpm0 */
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
      /* Skip over libtss2-tcti-device.so, /dev/tcm0 */
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-device.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-device.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-device.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-device.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-device.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-device.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
      /* Skip over libtss2-tcti-swtpm.so */
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-swtpm.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-swtpm.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-swtpm.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-swtpm.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-swtpm.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-swtpm.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-swtpm.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-swtpm.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-swtpm.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-swtpm.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
      /* Skip over libtss2-tcti-mssim.so */
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-mssim.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-mssim.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-mssim.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-mssim.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-libtss2-tcti-mssim.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-libtss2-tcti-mssim.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-mssim.so.0.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-mssim.so.0.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-libtss2-tcti-mssim.so.0.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-libtss2-tcti-mssim.so.0.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
-     TSS2_RC r;
+     TSS2_RC            r;
      TSS2_TCTI_CONTEXT *tcti;
-@@ -619,18 +804,33 @@ test_info_from_name_handle_fail (void **state)
+@@ -597,18 +762,33 @@
      expect_string(__wrap_dlopen, filename, "foo");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "foo");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-foo.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-foo.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
-     TSS2_RC rc = info_from_name ("foo", &info, &data);
-     assert_int_equal (rc, TSS2_TCTI_RC_NOT_SUPPORTED);
-@@ -741,18 +941,33 @@ test_tctildr_get_info_from_name (void **state)
+     TSS2_RC rc = info_from_name("foo", &info, &data);
+     assert_int_equal(rc, TSS2_TCTI_RC_NOT_SUPPORTED);
+@@ -719,18 +899,33 @@
      expect_string(__wrap_dlopen, filename, "foo");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "foo");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-tcti-foo.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-tcti-foo.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-foo.so.0");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so.0");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
      expect_string(__wrap_dlopen, filename, "libtss2-foo.so");
-     expect_value(__wrap_dlopen, flags, RTLD_NOW);
+     expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
      will_return(__wrap_dlopen, NULL);
 +    expect_string(__wrap_dlopen, filename, "@PREFIX@" "libtss2-foo.so");
-+    expect_value(__wrap_dlopen, flags, RTLD_NOW);
++    expect_int_value(__wrap_dlopen, flags, RTLD_NOW);
 +    will_return(__wrap_dlopen, NULL);
  
-     TSS2_RC rc = tctildr_get_info ("foo", &info, &data);
-     assert_int_equal (rc, TSS2_TCTI_RC_NOT_SUPPORTED);
+     TSS2_RC rc = tctildr_get_info("foo", &info, &data);
+     assert_int_equal(rc, TSS2_TCTI_RC_NOT_SUPPORTED);
diff --git a/pkgs/development/libraries/tpm2-tss/no-shadow.patch b/pkgs/development/libraries/tpm2-tss/no-shadow.patch
deleted file mode 100644
index a42bf06771d0..000000000000
--- a/pkgs/development/libraries/tpm2-tss/no-shadow.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index e2d579b8..0eac4ff3 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -672,9 +672,9 @@ AS_IF([test "$HOSTOS" = "Linux" && test "x$systemd_sysusers" != "xyes"],
-       AC_CHECK_PROG(adduser, adduser, yes)
-       AC_CHECK_PROG(addgroup, addgroup, yes)
-       AS_IF([test "x$addgroup" != "xyes" && test "x$groupadd" != "xyes" ],
--         [AC_MSG_ERROR([addgroup or groupadd are needed.])])
-+         [AC_MSG_WARN([addgroup or groupadd are needed.])])
-       AS_IF([test "x$adduser" != "xyes" && test "x$useradd" != "xyes" ],
--         [AC_MSG_ERROR([adduser or useradd are needed.])])])
-+         [AC_MSG_WARN([adduser or useradd are needed.])])])
- 
- AC_SUBST([PATH])
- 
