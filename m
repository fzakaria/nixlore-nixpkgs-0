From: "lorev" <lorenzopasqui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inetutils: 2.7 -> 2.8
Date: Mon, 09 Nov 2026 18:32:59 +0000
Message-ID: <585619.patch.d8e1a56d3014@nixpkgs.nixlore.dev>
In-Reply-To: <585619@nixpkgs.nixlore.dev>
References: <585619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585619/commits/d8e1a56d3014afc2725a372ba41af4b83be5061e
X-GitHub-Login: l0r3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inetutils/package.nix         | 37 +++----------------
 .../in/inetutils/tests-libls-2.sh.patch       | 18 ---------
 .../by-name/in/inetutils/tests-libls.sh.patch | 12 ------
 3 files changed, 6 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/in/inetutils/tests-libls-2.sh.patch
 delete mode 100644 pkgs/by-name/in/inetutils/tests-libls.sh.patch

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index b42101a350e1..e1d516057aab 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch,
   ncurses,
   perl,
   help2man,
@@ -12,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "inetutils";
-  version = "2.7";
+  version = "2.8";
 
   src = fetchurl {
     url = "mirror://gnu/inetutils/inetutils-${finalAttrs.version}.tar.gz";
-    hash = "sha256-oVa+HN48XA/+/CYhgNk2mmBIQIeQeqVUxieH0vQOwIY=";
+    hash = "sha256-V7PPT3dVWZKIHluioJpjsFqixWNCpg7UMFtfRZODkLU=";
   };
 
   outputs = [
@@ -29,37 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://git.congatec.com/yocto/meta-openembedded/commit/3402bfac6b595c622e4590a8ff5eaaa854e2a2a3
     ./inetutils-1_9-PATH_PROCNET_DEV.patch
-
-    (if stdenv.hostPlatform.isDarwin then ./tests-libls-2.sh.patch else ./tests-libls.sh.patch)
-
-    (fetchpatch {
-      name = "CVE-2026-24061_1.patch";
-      url = "https://codeberg.org/inetutils/inetutils/commit/fd702c02497b2f398e739e3119bed0b23dd7aa7b.patch";
-      hash = "sha256-d/FdQyLD0gYr+erFqKDr8Okf04DFXknFaN03ls2aonQ=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-24061_2.patch";
-      url = "https://codeberg.org/inetutils/inetutils/commit/ccba9f748aa8d50a38d7748e2e60362edd6a32cc.patch";
-      hash = "sha256-ws+ed5vb7kVMHEbqK7yj6FUT355pTv2RZEYuXs5M7Io=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-28372.patch";
-      url = "https://codeberg.org/inetutils/inetutils/commit/4db2f19f4caac03c7f4da6363c140bd70df31386.patch";
-      excludes = [
-        "NEWS.md"
-        "THANKS"
-      ];
-      hash = "sha256-ASgcaNC+yo3Hth4M32IVbD3jFt8mxcGtLfl+ULNt4Ag=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-32746.patch";
-      url = "https://codeberg.org/inetutils/inetutils/commit/6864598a29b652a6b69a958f5cd1318aa2b258af.patch";
-      excludes = [ "NEWS.md" ];
-      hash = "sha256-gQH4BZG9rkyGtOQjBqItx+fEBda/Wgg9f46VYPV8HLw=";
-    })
   ];
 
   strictDeps = true;
+  # Without this the build fails with
+  # > cc1: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+  # > cc1: some warnings being treated as errors
+  env.NIX_CFLAGS_COMPILE = "-Wformat";
   nativeBuildInputs = [
     help2man
     perl # for `whois'
diff --git a/pkgs/by-name/in/inetutils/tests-libls-2.sh.patch b/pkgs/by-name/in/inetutils/tests-libls-2.sh.patch
deleted file mode 100644
index 41c566811cac..000000000000
--- a/pkgs/by-name/in/inetutils/tests-libls-2.sh.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-tests: Remove bogus test for unsorted file listing and tests for -u and -c, which fail on apfs.
-
-Minimized from what Debian applies:
-https://git.hadrons.org/cgit/debian/pkgs/inetutils.git/tree/debian/patches/local/0006-tests-Remove-bogus-test-for-unsorted-file-listing.patch?id=8ab7f49fe5cf194e989ae6ae6a78eb65397c5778
---- a/tests/libls.sh
-+++ b/tests/libls.sh
-@@ -94 +93,0 @@ REPLY_C=`$LS -C $LSDIR`
--REPLY_Cf=`$LS -Cf $LSDIR`
-@@ -108,2 +106,0 @@ REPLY_n=`$LS -n $LSDIR`
--REPLY_Ccts=`$LS -Ccts $LSDIR`
--REPLY_Cuts=`$LS -Cuts $LSDIR`
-@@ -133,2 +129,0 @@ test `echo "$diff" | $GREP -c -v '^[.]\{1,2\}$'` -eq 0 ||
--test x"$REPLY_C" != x"$REPLY_Cf" ||
--  { errno=1; echo >&2 'Failed to disable sorting with "-f".'; }
-@@ -153,3 +146,0 @@ test x"$REPLY_l" != x"$REPLY_n" ||
--test x"$REPLY_Ccts" != x"$REPLY_Cuts" ||
--  { errno=1; echo >&2 'Failed to distinguish "-u" from "-c".'; }
--
diff --git a/pkgs/by-name/in/inetutils/tests-libls.sh.patch b/pkgs/by-name/in/inetutils/tests-libls.sh.patch
deleted file mode 100644
index d3fc7c68fae5..000000000000
--- a/pkgs/by-name/in/inetutils/tests-libls.sh.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-tests: Remove bogus test for unsorted file listing
-
-Minimized from what Debian applies:
-https://git.hadrons.org/cgit/debian/pkgs/inetutils.git/tree/debian/patches/local/0006-tests-Remove-bogus-test-for-unsorted-file-listing.patch?id=8ab7f49fe5cf194e989ae6ae6a78eb65397c5778
---- a/tests/libls.sh
-+++ b/tests/libls.sh
-@@ -91,1 +91,0 @@
--REPLY_Cf=`$LS -Cf $LSDIR`
-@@ -130,3 +129,0 @@
--test x"$REPLY_C" != x"$REPLY_Cf" ||
--  { errno=1; echo >&2 'Failed to disable sorting with "-f".'; }
--
