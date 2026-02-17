From: "Skye J" <skye@skyenet.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inetutils: fix darwin builds not working due to warning
Date: Tue, 17 Feb 2026 18:12:14 +0000
Message-ID: <491460.patch.a93d21e88d71@nixpkgs.nixlore.dev>
In-Reply-To: <491460@nixpkgs.nixlore.dev>
References: <491460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491460/commits/a93d21e88d7189aefc1b71004ee86bd58a92de9e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Hendrickson <ryan.hendrickson@alum.mit.edu>
(cherry picked from commit b3b0fef6a459288f46a645c9a7e9b58a7bb2e67f)
---
 pkgs/by-name/in/inetutils/package.nix         |  2 +-
 .../by-name/in/inetutils/tests-libls.sh.patch | 43 +++++++++++++++++--
 2 files changed, 41 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index ebbcb629359a..38deb0cc8e43 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -10,7 +10,6 @@
   libxcrypt,
   util-linux,
 }:
-
 stdenv.mkDerivation rec {
   pname = "inetutils";
   version = "2.7";
@@ -76,6 +75,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-servers";
 
+  hardeningDisable = lib.optional stdenv.hostPlatform.isDarwin "format";
   doCheck = true;
 
   installFlags = [ "SUIDMODE=" ];
diff --git a/pkgs/by-name/in/inetutils/tests-libls.sh.patch b/pkgs/by-name/in/inetutils/tests-libls.sh.patch
index d3fc7c68fae5..49925a5a8e4e 100644
--- a/pkgs/by-name/in/inetutils/tests-libls.sh.patch
+++ b/pkgs/by-name/in/inetutils/tests-libls.sh.patch
@@ -1,12 +1,49 @@
-tests: Remove bogus test for unsorted file listing
+tests: Remove bogus test for unsorted file listing and tests for -u and -c, which fail on apfs.
 
 Minimized from what Debian applies:
 https://git.hadrons.org/cgit/debian/pkgs/inetutils.git/tree/debian/patches/local/0006-tests-Remove-bogus-test-for-unsorted-file-listing.patch?id=8ab7f49fe5cf194e989ae6ae6a78eb65397c5778
 --- a/tests/libls.sh
 +++ b/tests/libls.sh
-@@ -91,1 +91,0 @@
+@@ -91,7 +91,6 @@ REPLY_a1=`$LS -a1 $LSDIR`
+ REPLY_A1=`$LS -A1 $LSDIR`
+
+ REPLY_C=`$LS -C $LSDIR`
 -REPLY_Cf=`$LS -Cf $LSDIR`
-@@ -130,3 +129,0 @@
+ REPLY_Cr=`$LS -Cr $LSDIR`
+ REPLY_Ct=`$LS -Ct $LSDIR`
+ REPLY_x=`$LS -x $LSDIR`
+@@ -101,13 +100,6 @@ REPLY_l=`$LS -l $LSDIR`
+ REPLY_lT=`$LS -l $LSDIR`
+ REPLY_n=`$LS -n $LSDIR`
+
+-# In an attempt to counteract lack of subsecond accuracy,
+-# probe the parent directory where timing is known to be more
+-# varied, than in the subdirectory "tests/".
+-#
+-REPLY_Ccts=`$LS -Ccts $LSDIR`
+-REPLY_Cuts=`$LS -Cuts $LSDIR`
+-
+ # All the following failure causes are checked and possibly
+ # brought to attention, independently of the other instances.
+ #
+@@ -130,9 +122,6 @@ test `echo "$diff" | $GREP -c -v '^[.]\{1,2\}$'` -eq 0 ||
+     fi
+   }
+
 -test x"$REPLY_C" != x"$REPLY_Cf" ||
 -  { errno=1; echo >&2 'Failed to disable sorting with "-f".'; }
 -
+ test x"$REPLY_C" != x"$REPLY_Cr" ||
+   { errno=1; echo >&2 'Failed to reverse sorting with "-r".'; }
+
+@@ -150,9 +139,6 @@ test x"$REPLY_l" != x"$REPLY_n" ||
+   { id -u && ! id -u -n ;} ||
+   { errno=1; echo >&2 'Failed to distinguish "-l" from "-n".'; }
+
+-test x"$REPLY_Ccts" != x"$REPLY_Cuts" ||
+-  { errno=1; echo >&2 'Failed to distinguish "-u" from "-c".'; }
+-
+ test $errno -ne 0 || $silence echo "Successful testing".
+
+ exit $errno
+
