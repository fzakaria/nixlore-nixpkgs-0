From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: 2.4.9 -> 2.5.19
Date: Thu, 21 Aug 2025 19:19:09 +0000
Message-ID: <435641.patch.39c6bc5a3c1d@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641/commits/39c6bc5a3c1d3b56a69d5f47505704a6ae8cb589
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/24.nix       | 25 ++++----
 pkgs/tools/security/gnupg/static.patch | 82 ++++++++++++--------------
 2 files changed, 53 insertions(+), 54 deletions(-)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 06a1d0967a8e..4b8920260457 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -36,11 +36,11 @@ assert guiSupport -> !enableMinimal;
 
 stdenv.mkDerivation rec {
   pname = "gnupg";
-  version = "2.4.9";
+  version = "2.5.19";
 
   src = fetchurl {
     url = "mirror://gnupg/gnupg/${pname}-${version}.tar.bz2";
-    hash = "sha256-3RerLpoE/XnTnYU/WZy8hSBi3bmrUqTd60F2/YswKWQ=";
+    hash = "sha256-ciqopCbdm0Tg0ZS3O/7jo+YX1lZ0zU0dBi5t8p8XiMY=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
@@ -86,8 +86,8 @@ stdenv.mkDerivation rec {
   freepgPatches = fetchFromGitLab {
     owner = "freepg";
     repo = "gnupg";
-    tag = "source-2.4.9-freepg";
-    hash = "sha256-wF+iR0OgnU8VI90NlFOXtN5aCRC0YY/X7sPiDXjJm5M=";
+    tag = "source-2.5.19-freepg";
+    hash = "sha256-3chtQlIV1DAgHSjIrPpiliLzDrrkrLP5KyRKisVI9Ts=";
   };
 
   patches = [
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
     # in the patch file.
     ./static.patch
   ]
-  ++ lib.map (v: "${freepgPatches}/STABLE-BRANCH-2-4-freepg/" + v) [
+  ++ lib.map (v: "${freepgPatches}/master-freepg/" + v) [
     "0002-gpg-accept-subkeys-with-a-good-revocation-but-no-sel.patch"
     "0003-gpg-allow-import-of-previously-known-keys-even-witho.patch"
     "0004-tests-add-test-cases-for-import-without-uid.patch"
@@ -117,17 +117,21 @@ stdenv.mkDerivation rec {
     "0018-Avoid-simple-memory-dumps-via-ptrace.patch"
     "0019-Disallow-compressed-signatures-and-certificates.patch"
     "0020-ssh-agent-emulation-under-systemd-inject-SSH_AUTH_SO.patch"
-    "0021-gpg-Sync-compliance-mode-cleanup-with-master.patch"
     "0022-gpg-emit-RSA-pubkey-algorithm-when-in-compatibility-.patch"
     "0023-gpg-Reintroduce-openpgp-as-distinct-from-rfc4880.patch"
     "0024-gpg-Emit-LibrePGP-material-only-in-compliance-gnupg.patch"
     "0025-gpg-gpgconf-list-report-actual-compliance-mode.patch"
     "0026-gpg-Default-to-compliance-openpgp.patch"
     "0027-gpg-Fix-newlines-in-Cleartext-Signature-Framework-CS.patch"
+    "0028-Revert-Remove-the-default-keyserver.patch"
     "0029-Add-keyboxd-systemd-support.patch"
     "0033-Support-large-RSA-keygen-in-non-batch-mode.patch"
     "0034-gpg-Verify-Text-mode-Signatures-over-binary-Literal-.patch"
-    "0039-gpg-Do-not-use-a-default-when-asking-for-another-out.patch"
+    "0037-fix-up-version-reporting.patch"
+    "0040-Add-missing-test-files-to-EXTRA_DIST.patch"
+    "0041-skip-trust-packets-during-import-restore.patch"
+    "0042-compat-ignore-truncated-line.patch"
+    "0043-fail-on-unprintable-armor-headers.patch"
   ];
 
   postPatch =
@@ -139,10 +143,11 @@ stdenv.mkDerivation rec {
     # A significant difference between the two seems to be that keys.openpgp.org is verifying keys, while keyserver.ubuntu.com isn't: https://unix.stackexchange.com/a/694528
     # The keys.openpgp.org also has a great FAQ: https://keys.openpgp.org/about/faq
     ''
-      substituteInPlace configure configure.ac \
+      substituteInPlace dirmngr/server.c \
         --replace-fail "hkps://keyserver.ubuntu.com"  "hkps://keys.openpgp.org"
-      substituteInPlace doc/gnupg.info-1 doc/dirmngr.texi \
-        --replace-fail "https://keyserver.ubuntu.com" "https://keys.openpgp.org"
+
+      substituteInPlace dirmngr/server.c \
+        --replace-fail "hkp://keyserver.ubuntu.com"  "hkp://keys.openpgp.org"
     ''
     + lib.optionalString (stdenv.hostPlatform.isLinux && withPcsc) ''
       sed -i 's,"libpcsclite\.so[^"]*","${lib.getLib pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
diff --git a/pkgs/tools/security/gnupg/static.patch b/pkgs/tools/security/gnupg/static.patch
index cfa7b7ea41d5..a8650187a6fa 100644
--- a/pkgs/tools/security/gnupg/static.patch
+++ b/pkgs/tools/security/gnupg/static.patch
@@ -52,59 +52,69 @@ index f5d8bef90..e7f4fb175 100755
  
  Use these variables to override the choices made by `configure' or to help
  it to find libraries and programs with nonstandard names/locations.
-@@ -16616,67 +16621,77 @@ else $as_nop
+@@ -15579,62 +15579,71 @@ else
  fi
  
    elif test "$with_tss" = intel; then
--    { printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for library containing Esys_Initialize" >&5
--printf %s "checking for library containing Esys_Initialize... " >&6; }
--if test ${ac_cv_search_Esys_Initialize+y}
--then :
--  printf %s "(cached) " >&6
--else $as_nop
+-    { $as_echo "$as_me:${as_lineno-$LINENO}: checking for library containing Esys_Initialize" >&5
+-$as_echo_n "checking for library containing Esys_Initialize... " >&6; }
+-if ${ac_cv_search_Esys_Initialize+:} false; then :
+-  $as_echo_n "(cached) " >&6
+-else
 -  ac_func_search_save_LIBS=$LIBS
 -cat confdefs.h - <<_ACEOF >conftest.$ac_ext
 -/* end confdefs.h.  */
- 
+-
 -/* Override any GCC internal prototype to avoid an error.
 -   Use char because int might match the return type of a GCC
 -   builtin and then its argument prototype would still apply.  */
+-#ifdef __cplusplus
+-extern "C"
+-#endif
 -char Esys_Initialize ();
 -int
--main (void)
+-main ()
 -{
 -return Esys_Initialize ();
 -  ;
 -  return 0;
 -}
 -_ACEOF
--for ac_lib in '' tss2-esys
--do
+-for ac_lib in '' tss2-esys; do
 -  if test -z "$ac_lib"; then
 -    ac_res="none required"
 -  else
 -    ac_res=-l$ac_lib
 -    LIBS="-l$ac_lib  $ac_func_search_save_LIBS"
 -  fi
--  if ac_fn_c_try_link "$LINENO"
--then :
+-  if ac_fn_c_try_link "$LINENO"; then :
 -  ac_cv_search_Esys_Initialize=$ac_res
 -fi
--rm -f core conftest.err conftest.$ac_objext conftest.beam \
+-rm -f core conftest.err conftest.$ac_objext \
 -    conftest$ac_exeext
--  if test ${ac_cv_search_Esys_Initialize+y}
--then :
+-  if ${ac_cv_search_Esys_Initialize+:} false; then :
 -  break
 -fi
 -done
--if test ${ac_cv_search_Esys_Initialize+y}
--then :
-+pkg_failed=no
+-if ${ac_cv_search_Esys_Initialize+:} false; then :
+-
+-else
+-  ac_cv_search_Esys_Initialize=no
+-fi
+-rm conftest.$ac_ext
+-LIBS=$ac_func_search_save_LIBS
+-fi
+-{ $as_echo "$as_me:${as_lineno-$LINENO}: result: $ac_cv_search_Esys_Initialize" >&5
+-$as_echo "$ac_cv_search_Esys_Initialize" >&6; }
+-ac_res=$ac_cv_search_Esys_Initialize
+-if test "$ac_res" != no; then :
+-  test "$ac_res" = "none required" || LIBS="$ac_res $LIBS"
+-  have_libtss=Intel
+-else
+-  as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
++  pkg_failed=no
 +{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for LIBTSS" >&5
 +printf %s "checking for LIBTSS... " >&6; }
- 
--else $as_nop
--  ac_cv_search_Esys_Initialize=no
 +if test -n "$LIBTSS_CFLAGS"; then
 +    pkg_cv_LIBTSS_CFLAGS="$LIBTSS_CFLAGS"
 + elif test -n "$PKG_CONFIG"; then
@@ -118,21 +128,10 @@ index f5d8bef90..e7f4fb175 100755
 +		      test "x$?" != "x0" && pkg_failed=yes
 +else
 +  pkg_failed=yes
- fi
--rm conftest.$ac_ext
--LIBS=$ac_func_search_save_LIBS
++fi
 + else
 +    pkg_failed=untried
- fi
--{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: $ac_cv_search_Esys_Initialize" >&5
--printf "%s\n" "$ac_cv_search_Esys_Initialize" >&6; }
--ac_res=$ac_cv_search_Esys_Initialize
--if test "$ac_res" != no
--then :
--  test "$ac_res" = "none required" || LIBS="$ac_res $LIBS"
--  have_libtss=Intel
--else $as_nop
--  as_fn_error $? "Intel TPM Software Stack requested but not found" "$LINENO" 5
++fi
 +if test -n "$LIBTSS_LIBS"; then
 +    pkg_cv_LIBTSS_LIBS="$LIBTSS_LIBS"
 + elif test -n "$PKG_CONFIG"; then
@@ -149,10 +148,7 @@ index f5d8bef90..e7f4fb175 100755
 +fi
 + else
 +    pkg_failed=untried
- fi
- 
-+
-+
++fi
 +if test $pkg_failed = yes; then
 +        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
 +printf "%s\n" "no" >&6; }
@@ -181,10 +177,9 @@ index f5d8bef90..e7f4fb175 100755
 +        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: yes" >&5
 +printf "%s\n" "yes" >&6; }
 +	have_libtss=Intel
-+fi
+ fi
+ 
    else
-     as_fn_error $? "Invalid TPM Software Stack requested: $with_tss" "$LINENO" 5
-   fi
 @@ -16768,7 +16783,6 @@ printf "%s\n" "$as_me: WARNING: Need Esys_TR_GetTpmHandle API (usually requires
  
  fi
@@ -217,5 +212,4 @@ index 94bc80583..e88d0f650 100644
    fi
    LIBS="$_save_libs"
 -- 
-2.51.0
-
+2.51.0
\ No newline at end of file
