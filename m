From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] inetutils: avoid a non-deterministic part of test
Date: Thu, 23 Oct 2025 12:12:59 +0000
Message-ID: <454871.patch.c5062f94e27d@nixpkgs.nixlore.dev>
In-Reply-To: <454871@nixpkgs.nixlore.dev>
References: <454871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454871/commits/c5062f94e27d6f6838b96607fa48e01cd7914f00
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/307976056/nixlog/3
/cc issue #423347

(cherry picked from commit cf58f5db61f3912aeac5a1932c12bce016d0f6ad)
---
 pkgs/by-name/in/inetutils/package.nix          |  4 ++++
 pkgs/by-name/in/inetutils/tests-libls.sh.patch | 12 ++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/in/inetutils/tests-libls.sh.patch

diff --git a/pkgs/by-name/in/inetutils/package.nix b/pkgs/by-name/in/inetutils/package.nix
index 20f5519a6d7d..655d43a187d3 100644
--- a/pkgs/by-name/in/inetutils/package.nix
+++ b/pkgs/by-name/in/inetutils/package.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
   patches = [
     # https://git.congatec.com/yocto/meta-openembedded/commit/3402bfac6b595c622e4590a8ff5eaaa854e2a2a3
     ./inetutils-1_9-PATH_PROCNET_DEV.patch
+  ]
+  # FIXME: apply unconditionally
+  ++ lib.optionals (stdenv.isAarch64 && stdenv.isLinux) [
+    ./tests-libls.sh.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/in/inetutils/tests-libls.sh.patch b/pkgs/by-name/in/inetutils/tests-libls.sh.patch
new file mode 100644
index 000000000000..d3fc7c68fae5
--- /dev/null
+++ b/pkgs/by-name/in/inetutils/tests-libls.sh.patch
@@ -0,0 +1,12 @@
+tests: Remove bogus test for unsorted file listing
+
+Minimized from what Debian applies:
+https://git.hadrons.org/cgit/debian/pkgs/inetutils.git/tree/debian/patches/local/0006-tests-Remove-bogus-test-for-unsorted-file-listing.patch?id=8ab7f49fe5cf194e989ae6ae6a78eb65397c5778
+--- a/tests/libls.sh
++++ b/tests/libls.sh
+@@ -91,1 +91,0 @@
+-REPLY_Cf=`$LS -Cf $LSDIR`
+@@ -130,3 +129,0 @@
+-test x"$REPLY_C" != x"$REPLY_Cf" ||
+-  { errno=1; echo >&2 'Failed to disable sorting with "-f".'; }
+-
