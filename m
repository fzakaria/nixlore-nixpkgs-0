From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] motion: fix cross compilation
Date: Sun, 03 May 2026 21:28:17 +0000
Message-ID: <516240.patch.015d547c2700@nixpkgs.nixlore.dev>
In-Reply-To: <516240@nixpkgs.nixlore.dev>
References: <516240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516240/commits/015d547c2700498be59eedf96440bf6f839df386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/motion/fix-cross.diff | 31 +++++++++++++++++++++++++++
 pkgs/by-name/mo/motion/package.nix    |  7 ++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mo/motion/fix-cross.diff

diff --git a/pkgs/by-name/mo/motion/fix-cross.diff b/pkgs/by-name/mo/motion/fix-cross.diff
new file mode 100644
index 000000000000..ffe630a81a8f
--- /dev/null
+++ b/pkgs/by-name/mo/motion/fix-cross.diff
@@ -0,0 +1,31 @@
+diff --git a/configure.ac b/configure.ac
+index ef7cb3e..135a082 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -64,9 +64,9 @@ CFLAGS="$HOLD_CFLAGS"
+ ##############################################################################
+ ###  Check libmicrohttpd - Required.  Needed for stream/webcontrol
+ ##############################################################################
+-AS_IF([pkg-config libmicrohttpd ], [
+-    TEMP_CFLAGS="$TEMP_CFLAGS "`pkg-config --cflags libmicrohttpd`
+-    TEMP_LIBS="$TEMP_LIBS "`pkg-config --libs libmicrohttpd`
++PKG_CHECK_MODULES([MICROHTTPD], [libmicrohttpd], [
++    TEMP_CPPFLAGS="$TEMP_CPPFLAGS $MICROHTTPD_CFLAGS"
++    TEMP_LIBS="$TEMP_LIBS $MICROHTTPD_LIBS"
+   ],[
+     AC_MSG_ERROR([Required package libmicrohttpd-dev not found, please check motion_guide.html and install necessary dependencies])
+   ]
+@@ -226,10 +226,10 @@ AS_IF([test "${FFMPEG}" = "no"], [
+ 
+     FFMPEG_DEPS="libavutil libavformat libavcodec libswscale libavdevice"
+     AC_MSG_CHECKING(for FFmpeg)
+-    AS_IF([pkg-config $FFMPEG_DEPS], [
++    PKG_CHECK_MODULES([TEMP_FFMPEG], [$FFMPEG_DEPS], [
+         FFMPEG_VER=`pkg-config --modversion libavformat`
+-        TEMP_CFLAGS="$TEMP_CFLAGS "`pkg-config --cflags $FFMPEG_DEPS`
+-        TEMP_LIBS="$TEMP_LIBS "`pkg-config --libs $FFMPEG_DEPS`
++        TEMP_CFLAGS="$TEMP_CFLAGS $TEMP_FFMPEG_CFLAGS"
++        TEMP_LIBS="$TEMP_LIBS $TEMP_FFMPEG_LIBS"
+         AC_DEFINE([HAVE_FFMPEG], [1], [Define to 1 if FFMPEG is around])
+         AC_MSG_RESULT(yes)
+       ],[
diff --git a/pkgs/by-name/mo/motion/package.nix b/pkgs/by-name/mo/motion/package.nix
index 067ad3e85510..83a86f860361 100644
--- a/pkgs/by-name/mo/motion/package.nix
+++ b/pkgs/by-name/mo/motion/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-NAzVFWWbys+jYYOifCOOoucAKfa19njIzXBQbtgGX9M=";
   };
 
+  patches = [
+    # https://github.com/Motion-Project/motion/pull/1959
+    ./fix-cross.diff
+  ];
+
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
