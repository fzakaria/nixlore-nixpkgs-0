From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lsdvd: enable on darwin
Date: Sun, 08 Nov 2026 00:38:42 +0000
Message-ID: <584774.patch.0c37656ed610@nixpkgs.nixlore.dev>
In-Reply-To: <584774@nixpkgs.nixlore.dev>
References: <584774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584774/commits/0c37656ed610b893a2cecd1ce5f3de993d25ba27
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should also build on BSD, hence platforms.unix.
---
 pkgs/by-name/ls/lsdvd/fix-clang-build.patch | 40 +++++++++++++++++++++
 pkgs/by-name/ls/lsdvd/package.nix           |  6 +++-
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ls/lsdvd/fix-clang-build.patch

diff --git a/pkgs/by-name/ls/lsdvd/fix-clang-build.patch b/pkgs/by-name/ls/lsdvd/fix-clang-build.patch
new file mode 100644
index 000000000000..0d4a9a2f842d
--- /dev/null
+++ b/pkgs/by-name/ls/lsdvd/fix-clang-build.patch
@@ -0,0 +1,40 @@
+--- a/lsdvd.c
++++ b/lsdvd.c
+@@ -367,6 +367,19 @@
+ }
+ 
+ 
++/* Replacement logger to send output to stderr, ensuring
++   stdout is always understandable as xml, json, perl, python,
++   etc.  Without this, the 'Encrypted DVD support unavailable'
++   message can show up in the generated files.  */
++static void dvdlogger(void *, dvd_logger_level_t,
++                      const char *fmt, va_list list)
++{
++	fprintf(stderr, "libdvdread: ");
++	vfprintf(stderr, fmt, list);
++	fprintf(stderr, "\n");
++}
++
++
+ int main(int argc, char *argv[])
+ {
+ 	char title[DVD_TITLE_MAX+1];
+@@ -424,17 +437,6 @@
+ 		return 1;
+ 	}
+ 
+-	/* Replacement logger to send output to stderr, ensuring
+-	   stdout is always understandable as xml, json, perl, python,
+-	   etc.  Without this, the 'Encrypted DVD support unavailable'
+-	   message can show up in the generated files.  */
+-	void dvdlogger(void *, dvd_logger_level_t,
+-		       const char *fmt, va_list list)
+-	{
+-		fprintf(stderr, "libdvdread: ");
+-		vfprintf(stderr, fmt, list);
+-		fprintf(stderr, "\n");
+-	}
+ 	dvd_logger_cb logcb = { dvdlogger };
+ 	dvd = DVDOpen2(NULL, &logcb, dvd_device);
+ 	if( !dvd ) {
diff --git a/pkgs/by-name/ls/lsdvd/package.nix b/pkgs/by-name/ls/lsdvd/package.nix
index 02ad82fba668..443d64d5a68b 100644
--- a/pkgs/by-name/ls/lsdvd/package.nix
+++ b/pkgs/by-name/ls/lsdvd/package.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NCMd0gj8jF0xpixMz3Vp77O+vG/Qso98HxFwoB+b3Zc=";
   };
 
+  patches = [
+    ./fix-clang-build.patch
+  ];
+
   buildInputs = [
     libdvdread
     libxml2
@@ -33,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/lsdvd/";
     description = "Display information about audio, video, and subtitle tracks on a DVD";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "lsdvd";
   };
 })
