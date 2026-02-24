From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utsushi: remove boost_system from autoconfig
Date: Tue, 24 Feb 2026 16:14:13 +0000
Message-ID: <493700.patch.1f9e6d6bee22@nixpkgs.nixlore.dev>
In-Reply-To: <493700@nixpkgs.nixlore.dev>
References: <493700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493700/commits/1f9e6d6bee22473a14dea4cca2e4d59b27fea039
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applies https://aur.archlinux.org/cgit/aur.git/plain/remove-boost-system.patch?h=imagescan&id=78b5d1fac2599ca7ef7d6e2c2a632e2ee70ed5c0
the patch is not included directly as it cannot be applied as is
---
 pkgs/by-name/ut/utsushi/package.nix           |  2 ++
 .../ut/utsushi/remove-boost.system.patch      | 31 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ut/utsushi/remove-boost.system.patch

diff --git a/pkgs/by-name/ut/utsushi/package.nix b/pkgs/by-name/ut/utsushi/package.nix
index ff5ca581154e..03416b06ab30 100644
--- a/pkgs/by-name/ut/utsushi/package.nix
+++ b/pkgs/by-name/ut/utsushi/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/iscan/files/iscan-3.65.0-sane-backends-1.1.patch?id=dec60bb6900d6ebdaaa6aa1dcb845b30b739f9b5";
       sha256 = "sha256-AmMZ+/lrUMR7IU+S8MEn0Ji5pqOiD6izFJBsJ0tCCCw=";
     })
+    # original source: https://aur.archlinux.org/cgit/aur.git/plain/remove-boost-system.patch?h=imagescan&id=78b5d1fac2599ca7ef7d6e2c2a632e2ee70ed5c0
+    ./remove-boost.system.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ut/utsushi/remove-boost.system.patch b/pkgs/by-name/ut/utsushi/remove-boost.system.patch
new file mode 100644
index 000000000000..a9b9ca0aece5
--- /dev/null
+++ b/pkgs/by-name/ut/utsushi/remove-boost.system.patch
@@ -0,0 +1,31 @@
+diff --git a/configure.ac.original b/configure.ac
+index 8997eb9..8613429 100644
++++ b/configure.ac
+--- a/configure.ac.original
+@@ -245,8 +245,7 @@ AM_CONDITIONAL([with_static_enabled], [test xyes = x$enable_static])
+                                 dnl  cross-platform C++ extensions
+ AS_IF([test xyes != x$with_included_boost],
+   [AX_BOOST_BASE([1.49.0],
+-     [AX_BOOST_SYSTEM
+-      AX_BOOST_FILESYSTEM
++     [AX_BOOST_FILESYSTEM
+       AX_BOOST_IOSTREAMS
+       AX_BOOST_PROGRAM_OPTIONS
+       AS_IF([test $__cplusplus -lt 201103], [AX_BOOST_REGEX])
+@@ -270,7 +269,6 @@ AS_IF([test xyes = x$with_included_boost],
+       aux_dir=`echo $ac_aux_dir | sed "s,^$srcdir/,,"`
+       BOOST_CPPFLAGS="-I\$(top_srcdir)/$aux_dir/boost"
+       BOOST_LDFLAGS="-L\$(top_builddir)/$aux_dir/boost/lib"
+-      BOOST_SYSTEM_LIB=-lboost_system
+       BOOST_FILESYSTEM_LIB=-lboost_filesystem
+       BOOST_IOSTREAMS_LIB=-lboost_iostreams
+       BOOST_PROGRAM_OPTIONS_LIB=-lboost_program_options
+@@ -324,7 +322,7 @@ AS_IF([test xyes = x$with_boost_unit_test_framework],
+ #  Work around implicit dependencies on Boost.System through the use
+ #  of Boost.Filesystem in several locations.
+ 
+-BOOST_FILESYSTEM_LIB="$BOOST_FILESYSTEM_LIB $BOOST_SYSTEM_LIB"
++BOOST_FILESYSTEM_LIB="$BOOST_FILESYSTEM_LIB"
+ 
+                                 dnl  documentation generation tools
+ AC_CHECK_PROGS([DOXYGEN], [doxygen])
