From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gzip: 1.14 -> 1.15
Date: Mon, 21 Sep 2026 13:39:34 +0000
Message-ID: <565552.patch.e5441cffa62a@nixpkgs.nixlore.dev>
In-Reply-To: <565552@nixpkgs.nixlore.dev>
References: <565552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565552/commits/e5441cffa62a936e9832f22cb523bbbf3f5832e6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.gnu.org/archive/html/bug-gzip/2026-09/msg00030.html
https://gitweb.git.savannah.gnu.org/gitweb/?p=gzip.git;a=shortlog;h=v1.15
---
 .../0002-aarch64-linux-header-order.patch     | 40 ++++++++++++++
 pkgs/by-name/gz/gzip/CVE-2026-41991.patch     | 52 -------------------
 pkgs/by-name/gz/gzip/CVE-2026-41992.patch     | 35 -------------
 pkgs/by-name/gz/gzip/package.nix              |  8 +--
 4 files changed, 44 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/gz/gzip/0002-aarch64-linux-header-order.patch
 delete mode 100644 pkgs/by-name/gz/gzip/CVE-2026-41991.patch
 delete mode 100644 pkgs/by-name/gz/gzip/CVE-2026-41992.patch

diff --git a/pkgs/by-name/gz/gzip/0002-aarch64-linux-header-order.patch b/pkgs/by-name/gz/gzip/0002-aarch64-linux-header-order.patch
new file mode 100644
index 000000000000..954fe307ae60
--- /dev/null
+++ b/pkgs/by-name/gz/gzip/0002-aarch64-linux-header-order.patch
@@ -0,0 +1,40 @@
+From b4ed8e73401968bcad749afb0e636dd3ec205ca7 Mon Sep 17 00:00:00 2001
+From: Jim Meyering <meyering@meta.com>
+Date: Mon, 21 Sep 2026 01:42:18 -0700
+Subject: [PATCH] build: avoid failure to build on linux aarch64
+
+* gzip.c: Include gzip.h only after all system headers.
+gzip.h's "head" definition affected a subsequent signal.h-
+included system struct member named "head".
+Reported by Adam Sampson in https://bugs.gnu.org/81904
+---
+ gzip.c | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/gzip.c b/gzip.c
+index 220f6fc..6c0af7f 100644
+--- a/gzip.c
++++ b/gzip.c
+@@ -58,7 +58,6 @@ static char const license_msg[] =
+ 
+ #include "tailor.h"
+ 
+-#include "gzip.h"
+ #include "lzw.h"
+ #include "revision.h"
+ #include "version.h"
+@@ -99,6 +98,11 @@ static char const license_msg[] =
+ #  include <utimens.h>
+ #endif
+ 
++/* Include this only after all system headers. Otherwise, its definition
++   of "head" conflicts with member names in linux-headers 7.2.6's
++   asm/sigcontext.h pulled in via <signal.h>.  */
++#include "gzip.h"
++
+ #ifndef MAX_PATH_LEN
+ #  define MAX_PATH_LEN   1024 /* max pathname length */
+ #endif
+-- 
+2.55.0
+
diff --git a/pkgs/by-name/gz/gzip/CVE-2026-41991.patch b/pkgs/by-name/gz/gzip/CVE-2026-41991.patch
deleted file mode 100644
index 657d8553bcd2..000000000000
--- a/pkgs/by-name/gz/gzip/CVE-2026-41991.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-From 4e6f8b24ab823146ab8776f0b7fe486ab34d4269 Mon Sep 17 00:00:00 2001
-From: Paul Eggert <eggert@cs.ucla.edu>
-Date: Thu, 16 Apr 2026 12:11:44 -0700
-Subject: gzexe: use -C if lacking mktemp
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-(Problem reported by Michał Majchrowicz.)
-* gzexe.in: If mktemp is needed but not installed,
-use ‘set -C’ to avoid a race when creating a temporary file.
-* zdiff.in: Use the same pattern here, even though the old
-code was probably OK anyway.
----
- gzexe.in | 1 +
- zdiff.in | 7 +++----
- 2 files changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/gzexe.in b/gzexe.in
-index ea4ef94..f3d46cc 100644
---- a/gzexe.in
-+++ b/gzexe.in
-@@ -127,6 +127,7 @@ for i do
-     tmp=`mktemp "${dir}gzexeXXXXXXXXX"`
-   else
-     tmp=${dir}gzexe$$
-+    (umask 77; set -C; > "$tmp")
-   fi && { cp -p "$file" "$tmp" 2>/dev/null || cp "$file" "$tmp"; } || {
-     res=$?
-     printf >&2 '%s\n' "$0: cannot copy $file"
-diff --git a/zdiff.in b/zdiff.in
-index 289e466..53266df 100644
---- a/zdiff.in
-+++ b/zdiff.in
-@@ -156,12 +156,11 @@ case $file2 in
-                           *) TMPDIR=/tmp/;;
-                         esac
-                         if command -v mktemp >/dev/null 2>&1; then
--                          tmp=`mktemp "${TMPDIR}zdiffXXXXXXXXX"` ||
--                            exit 2
-+                          tmp=`mktemp "${TMPDIR}zdiffXXXXXXXXX"`
-                         else
--                          set -C
-                           tmp=${TMPDIR}zdiff$$
--                        fi
-+                          (umask 77; set -C; > "$tmp")
-+                        fi &&
-                         'gzip' -cdfq -- "$file2" > "$tmp" || exit 2
-                         gzip_status=$(
-                           exec 4>&1
--- 
-cgit v1.2.3
diff --git a/pkgs/by-name/gz/gzip/CVE-2026-41992.patch b/pkgs/by-name/gz/gzip/CVE-2026-41992.patch
deleted file mode 100644
index f7576a2b7872..000000000000
--- a/pkgs/by-name/gz/gzip/CVE-2026-41992.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 63dbf6b3b9e6e781df1a6a64e609b10e23969681 Mon Sep 17 00:00:00 2001
-From: Paul Eggert <eggert@cs.ucla.edu>
-Date: Wed, 15 Apr 2026 12:00:17 -0700
-Subject: gzip: don’t mishandle .lzh after .Z
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Problem reported by Michał Majchrowicz.
-* unlzh.c (read_c_len): Clear left and right when n == 0.
----
- unlzh.c | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-(limited to 'unlzh.c')
-
-diff --git a/unlzh.c b/unlzh.c
-index 3320196..a6cf109 100644
---- a/unlzh.c
-+++ b/unlzh.c
-@@ -232,6 +232,12 @@ read_c_len ()
-         c = getbits(CBIT);
-         for (i = 0; i < NC; i++) c_len[i] = 0;
-         for (i = 0; i < 4096; i++) c_table[i] = c;
-+
-+        /* Needed in case LEFT and RIGHT are reused from a previous
-+           LZW decompression.  It may be overkill to clear all of both
-+           arrays, but nobody has had time to analyze this carefully.  */
-+        memzero(left, (2 * NC - 1) * sizeof *left);
-+        memzero(right, (2 * NC - 1) * sizeof *left);
-     } else {
-         i = 0;
-         while (i < n) {
--- 
-cgit v1.3
diff --git a/pkgs/by-name/gz/gzip/package.nix b/pkgs/by-name/gz/gzip/package.nix
index d66f994b2796..26c077bfe1bc 100644
--- a/pkgs/by-name/gz/gzip/package.nix
+++ b/pkgs/by-name/gz/gzip/package.nix
@@ -17,17 +17,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gzip";
-  version = "1.14";
+  version = "1.15";
 
   src = fetchurl {
     url = "mirror://gnu/gzip/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Aae4gb0iC/32Ffl7hxj4C9/T9q3ThbmT3Pbv0U6MCsY=";
+    hash = "sha256-mqDMeA3sFWuCgoRIM7NCq3ywjCXSzZoYac3Q3zHe/0g=";
   };
 
   patches = [
     ./0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
-    ./CVE-2026-41991.patch
-    ./CVE-2026-41992.patch
+    # https://lists.gnu.org/archive/html/bug-gzip/2026-09/msg00032.html
+    ./0002-aarch64-linux-header-order.patch
   ];
 
   outputs = [
