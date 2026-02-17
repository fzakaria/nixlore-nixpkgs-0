From: "Skye J" <skye@skyenet.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] inetutils: Remove context from libls.sh patch
Date: Tue, 17 Feb 2026 18:12:15 +0000
Message-ID: <491460.patch.6c12ac83df1d@nixpkgs.nixlore.dev>
In-Reply-To: <491460@nixpkgs.nixlore.dev>
References: <491460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491460/commits/6c12ac83df1dd5630c2da3e98dfdc3ecfc9b0194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 729a807f194c2133aa149867b0632b204a326182)
---
 .../by-name/in/inetutils/tests-libls.sh.patch | 39 ++-----------------
 1 file changed, 4 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/in/inetutils/tests-libls.sh.patch b/pkgs/by-name/in/inetutils/tests-libls.sh.patch
index 49925a5a8e4e..41c566811cac 100644
--- a/pkgs/by-name/in/inetutils/tests-libls.sh.patch
+++ b/pkgs/by-name/in/inetutils/tests-libls.sh.patch
@@ -4,46 +4,15 @@ Minimized from what Debian applies:
 https://git.hadrons.org/cgit/debian/pkgs/inetutils.git/tree/debian/patches/local/0006-tests-Remove-bogus-test-for-unsorted-file-listing.patch?id=8ab7f49fe5cf194e989ae6ae6a78eb65397c5778
 --- a/tests/libls.sh
 +++ b/tests/libls.sh
-@@ -91,7 +91,6 @@ REPLY_a1=`$LS -a1 $LSDIR`
- REPLY_A1=`$LS -A1 $LSDIR`
-
- REPLY_C=`$LS -C $LSDIR`
+@@ -94 +93,0 @@ REPLY_C=`$LS -C $LSDIR`
 -REPLY_Cf=`$LS -Cf $LSDIR`
- REPLY_Cr=`$LS -Cr $LSDIR`
- REPLY_Ct=`$LS -Ct $LSDIR`
- REPLY_x=`$LS -x $LSDIR`
-@@ -101,13 +100,6 @@ REPLY_l=`$LS -l $LSDIR`
- REPLY_lT=`$LS -l $LSDIR`
- REPLY_n=`$LS -n $LSDIR`
-
--# In an attempt to counteract lack of subsecond accuracy,
--# probe the parent directory where timing is known to be more
--# varied, than in the subdirectory "tests/".
--#
+@@ -108,2 +106,0 @@ REPLY_n=`$LS -n $LSDIR`
 -REPLY_Ccts=`$LS -Ccts $LSDIR`
 -REPLY_Cuts=`$LS -Cuts $LSDIR`
--
- # All the following failure causes are checked and possibly
- # brought to attention, independently of the other instances.
- #
-@@ -130,9 +122,6 @@ test `echo "$diff" | $GREP -c -v '^[.]\{1,2\}$'` -eq 0 ||
-     fi
-   }
-
+@@ -133,2 +129,0 @@ test `echo "$diff" | $GREP -c -v '^[.]\{1,2\}$'` -eq 0 ||
 -test x"$REPLY_C" != x"$REPLY_Cf" ||
 -  { errno=1; echo >&2 'Failed to disable sorting with "-f".'; }
--
- test x"$REPLY_C" != x"$REPLY_Cr" ||
-   { errno=1; echo >&2 'Failed to reverse sorting with "-r".'; }
-
-@@ -150,9 +139,6 @@ test x"$REPLY_l" != x"$REPLY_n" ||
-   { id -u && ! id -u -n ;} ||
-   { errno=1; echo >&2 'Failed to distinguish "-l" from "-n".'; }
-
+@@ -153,3 +146,0 @@ test x"$REPLY_l" != x"$REPLY_n" ||
 -test x"$REPLY_Ccts" != x"$REPLY_Cuts" ||
 -  { errno=1; echo >&2 'Failed to distinguish "-u" from "-c".'; }
 -
- test $errno -ne 0 || $silence echo "Successful testing".
-
- exit $errno
-
