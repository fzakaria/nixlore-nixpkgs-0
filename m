From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] darwin.file_cmds: 457.140.3 -> 475
Date: Mon, 04 May 2026 09:23:07 +0000
Message-ID: <516396.patch.c9d502a8cb46@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/c9d502a8cb46162643e6276d9dbb9afbf02dab94
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/file_cmds/compare/file_cmds-457.140.3...file_cmds-475
---
 .../by-name/fi/file_cmds/meson.build.in       |  4 ++-
 .../darwin/by-name/fi/file_cmds/package.nix   | 13 +++++---
 ...missing-extern-unix2003_compat-to-ls.patch | 26 ---------------
 ...nditionalize-O_RESOLVE_BENEATH-usage.patch | 28 ++++++++++++++++
 ...-missing-ifdef-for-private-APFS-APIs.patch | 33 -------------------
 .../darwin/sourceRelease/versions.json        |  4 +--
 6 files changed, 41 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Add-missing-extern-unix2003_compat-to-ls.patch
 create mode 100644 pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Conditionalize-O_RESOLVE_BENEATH-usage.patch
 delete mode 100644 pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0002-Add-missing-ifdef-for-private-APFS-APIs.patch

diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/meson.build.in b/pkgs/os-specific/darwin/by-name/fi/file_cmds/meson.build.in
index 9919a3d90b3a..a990f4ca903f 100644
--- a/pkgs/os-specific/darwin/by-name/fi/file_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/by-name/fi/file_cmds/meson.build.in
@@ -20,6 +20,7 @@ bzip2 = dependency('bzip2')
 xz = dependency('liblzma')
 libmd = dependency('libmd')
 libxo = dependency('libxo')
+ncurses = dependency('ncurses')
 zlib = dependency('zlib')
 
 copyfile = cc.find_library('copyfile')
@@ -218,10 +219,11 @@ install_man(f'ln/symlink.7')
 executable(
     'ls',
     c_args : [
+        '-DCOLORLS',
         # https://github.com/apple-oss-distributions/xnu/blob/94d3b452840153a99b38a3a9659680b2a006908e/bsd/sys/stat.h#L520
         '-DSF_DATALESS=0x40000000',
     ],
-    dependencies : [ libutil ],
+    dependencies : [ libutil, ncurses ],
     install : true,
     sources: [
         'ls/cmp.c',
diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix b/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
index ee65018d6c6f..ba754ddee3ee 100644
--- a/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  apple-sdk_26,
   bzip2,
   copyfile,
   less,
@@ -7,6 +8,7 @@
   libutil,
   libxo,
   mkAppleDerivation,
+  ncurses,
   pkg-config,
   removefile,
   shell_cmds,
@@ -91,13 +93,12 @@ mkAppleDerivation {
     "xattr"
   ];
 
-  xcodeHash = "sha256-KEZYuaDxLdprF+wGiszUdTXPQBfLNj0xP9Y0uarNjSs=";
+  xcodeHash = "sha256-O1eJGFrSVIZbZvBSonKkG4MeYZQ8W6izpYEcHIE+/DM=";
 
   patches = [
-    # Fixes build of ls
-    ./patches/0001-Add-missing-extern-unix2003_compat-to-ls.patch
-    # Add missing conditional to avoid using private APFS APIs that we lack headers for using.
-    ./patches/0002-Add-missing-ifdef-for-private-APFS-APIs.patch
+    # `O_RESOLVE_BENEATH` was added in macOS 26, but our default deployment target is older than that.
+    # Make its usage conditional.
+    ./patches/0001-Conditionalize-O_RESOLVE_BENEATH-usage.patch
   ];
 
   nativeBuildInputs = [ pkg-config ];
@@ -105,11 +106,13 @@ mkAppleDerivation {
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   buildInputs = [
+    apple-sdk_26 # For `O_RESOLVE_BENEATH` and `AT_RESOLVE_BENEATH`
     bzip2
     copyfile
     libmd
     libutil
     libxo
+    ncurses
     removefile
     xz
     zlib
diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Add-missing-extern-unix2003_compat-to-ls.patch b/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Add-missing-extern-unix2003_compat-to-ls.patch
deleted file mode 100644
index 45da78e34f9e..000000000000
--- a/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Add-missing-extern-unix2003_compat-to-ls.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 9e2185bde1320273b6465d272e1a36bff29fb9d6 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 7 Sep 2024 09:37:31 -0400
-Subject: [PATCH 1/3] Add missing extern unix2003_compat to ls
-
----
- ls/ls.h | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/ls/ls.h b/ls/ls.h
-index 2a41c8b..ff9c3a9 100644
---- a/ls/ls.h
-+++ b/ls/ls.h
-@@ -114,4 +114,9 @@ typedef struct {
- 	char data[1];
- } NAMES;
- 
-+#ifdef __APPLE__
-+#include <stdbool.h>
-+extern bool unix2003_compat;
-+#endif
-+
- #endif /* _LS_H_ */
--- 
-2.46.0
-
diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Conditionalize-O_RESOLVE_BENEATH-usage.patch b/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Conditionalize-O_RESOLVE_BENEATH-usage.patch
new file mode 100644
index 000000000000..4121e10a19ee
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Conditionalize-O_RESOLVE_BENEATH-usage.patch
@@ -0,0 +1,28 @@
+From dc8df286a20aedd8295b69798346b0d893e30773 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 10 Apr 2026 20:08:11 -0400
+Subject: [PATCH] Conditionalize-O_RESOLVE_BENEATH-usage
+
+---
+ cp/cp.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/cp/cp.c b/cp/cp.c
+index b1cac37..8ed535a 100644
+--- a/cp/cp.c
++++ b/cp/cp.c
+@@ -331,6 +331,11 @@ copy(char *argv[], enum op type, int fts_options, struct stat *root_stat)
+ 	mode_t mask, mode;
+ 	bool beneath = Rflag && type != FILE_TO_FILE;
+ 
++	/* `O_RESOLVE_BENEATH` is only supported on macOS 26 or newer */
++	if (!__builtin_available(macOS 26.0, *)) {
++		beneath = false;
++	}
++
+ 	/*
+ 	 * Keep an inverted copy of the umask, for use in correcting
+ 	 * permissions on created directories when not using -p.
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0002-Add-missing-ifdef-for-private-APFS-APIs.patch b/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0002-Add-missing-ifdef-for-private-APFS-APIs.patch
deleted file mode 100644
index d353afbe5636..000000000000
--- a/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0002-Add-missing-ifdef-for-private-APFS-APIs.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From c40768a7a0cd4bcc75a408880e79135ad33292b5 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 7 Sep 2024 09:44:20 -0400
-Subject: [PATCH 2/3] Add missing #ifdef for private APFS APIs
-
----
- mtree/commoncrypto.c | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/mtree/commoncrypto.c b/mtree/commoncrypto.c
-index 75790dd..e04d1c6 100644
---- a/mtree/commoncrypto.c
-+++ b/mtree/commoncrypto.c
-@@ -254,6 +254,7 @@ get_xdstream_privateid(char *path, char *buf) {
- 			nextName += strlen(name) + 1;
- 		}
- 
-+#ifdef APFSIOC_XDSTREAM_OBJ_ID
- 		for (int i = 0; i < xattrIndex; i++) {
- 			char *name = xattrs[i];
- 			// System volume has stream based xattrs only in form of resource forks
-@@ -275,7 +276,7 @@ get_xdstream_privateid(char *path, char *buf) {
- 				}
- 			}
- 		}
--
-+#endif
- 		ai->xdstream_priv_id = xd_obj_id;
- 		// insert a dummy value as digest is not used in presence of mflag
- 		ai->digest = "authapfs";
--- 
-2.46.0
-
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 0621444404ba..d5193de49a34 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -172,8 +172,8 @@
     "version": "368.60.2"
   },
   "file_cmds": {
-    "hash": "sha256-Rf/XA6uEaj7Wps2s8Oc/OhQVBjz8XiqJlj+cxjiQfQU=",
-    "version": "457.140.3"
+    "hash": "sha256-1hdTjg1Nf31gAhwjQEhRZQhaqayC8x7PGHAwZ1aEIm8=",
+    "version": "475"
   },
   "hfs": {
     "hash": "sha256-WqXzEVvveaOvTbVN/HzKdDxeHYmxEfLhV3WjO/S+u1E=",
