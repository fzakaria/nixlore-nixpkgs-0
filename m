From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gzip: move to by-name
Date: Mon, 21 Sep 2026 13:39:33 +0000
Message-ID: <565552.patch.b5eb7b3b177e@nixpkgs.nixlore.dev>
In-Reply-To: <565552@nixpkgs.nixlore.dev>
References: <565552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565552/commits/b5eb7b3b177ed2b42f4c9e0b99b27220a570397b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...tamps-when-GZIP_NO_TIMESTAMPS-is-set.patch |  48 ++++++++
 pkgs/by-name/gz/gzip/CVE-2026-41991.patch     |  52 +++++++++
 pkgs/by-name/gz/gzip/CVE-2026-41992.patch     |  35 ++++++
 pkgs/by-name/gz/gzip/package.nix              | 103 ++++++++++++++++++
 ...tamps-when-GZIP_NO_TIMESTAMPS-is-set.patch |  48 --------
 .../compression/gzip/CVE-2026-41991.patch     |  52 ---------
 .../compression/gzip/CVE-2026-41992.patch     |  35 ------
 pkgs/tools/compression/gzip/default.nix       | 103 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 238 insertions(+), 240 deletions(-)
 create mode 100644 pkgs/by-name/gz/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
 create mode 100644 pkgs/by-name/gz/gzip/CVE-2026-41991.patch
 create mode 100644 pkgs/by-name/gz/gzip/CVE-2026-41992.patch
 create mode 100644 pkgs/by-name/gz/gzip/package.nix
 delete mode 100644 pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
 delete mode 100644 pkgs/tools/compression/gzip/CVE-2026-41991.patch
 delete mode 100644 pkgs/tools/compression/gzip/CVE-2026-41992.patch
 delete mode 100644 pkgs/tools/compression/gzip/default.nix

diff --git a/pkgs/by-name/gz/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch b/pkgs/by-name/gz/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
new file mode 100644
index 000000000000..bc524cc4f8bf
--- /dev/null
+++ b/pkgs/by-name/gz/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
@@ -0,0 +1,48 @@
+From 96c1a24911e6992ab4e98354b7ae9077b852cac3 Mon Sep 17 00:00:00 2001
+From: h7x4 <h7x4@nani.wtf>
+Date: Fri, 7 Aug 2026 16:24:51 +0900
+Subject: [PATCH] Don't add timestamps when `$GZIP_NO_TIMESTAMPS` is set
+
+This patch is a nixpkgs specific change that makes gzip set its `-n`
+flag whenever `$GZIP_NO_TIMESTAMPS` is set. This envvar is typically set
+by stdenv's `setup.sh` to stop gzip from adding timestamps to archive
+headers.
+
+See https://github.com/NixOS/nixpkgs/issues/86348
+
+Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
+---
+ gzip.c          | 4 ++--
+ tests/timestamp | 1 +
+ 2 files changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/gzip.c b/gzip.c
+index 914247d..084b361 100644
+--- a/gzip.c
++++ b/gzip.c
+@@ -586,8 +586,8 @@ int main (int argc, char **argv)
+     /* By default, save name and timestamp on compression but do not
+      * restore them on decompression.
+      */
+-    if (no_time < 0) no_time = decompress;
+-    if (no_name < 0) no_name = decompress;
++    if (no_time < 0) no_time = decompress || getenv("GZIP_NO_TIMESTAMPS") != NULL;
++    if (no_name < 0) no_name = decompress || getenv("GZIP_NO_TIMESTAMPS") != NULL;
+ 
+     file_count = argc - optind;
+ 
+diff --git a/tests/timestamp b/tests/timestamp
+index ab1ca50..3a734ac 100755
+--- a/tests/timestamp
++++ b/tests/timestamp
+@@ -22,6 +22,7 @@
+ TZ=UTC0
+ export TZ
+ oldIFS=$IFS
++unset GZIP_NO_TIMESTAMPS
+ 
+ # On platforms supporting timestamps outside gzip's range,
+ # test that gzip warns when converting them to gzip format.
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/gz/gzip/CVE-2026-41991.patch b/pkgs/by-name/gz/gzip/CVE-2026-41991.patch
new file mode 100644
index 000000000000..657d8553bcd2
--- /dev/null
+++ b/pkgs/by-name/gz/gzip/CVE-2026-41991.patch
@@ -0,0 +1,52 @@
+From 4e6f8b24ab823146ab8776f0b7fe486ab34d4269 Mon Sep 17 00:00:00 2001
+From: Paul Eggert <eggert@cs.ucla.edu>
+Date: Thu, 16 Apr 2026 12:11:44 -0700
+Subject: gzexe: use -C if lacking mktemp
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+(Problem reported by Michał Majchrowicz.)
+* gzexe.in: If mktemp is needed but not installed,
+use ‘set -C’ to avoid a race when creating a temporary file.
+* zdiff.in: Use the same pattern here, even though the old
+code was probably OK anyway.
+---
+ gzexe.in | 1 +
+ zdiff.in | 7 +++----
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/gzexe.in b/gzexe.in
+index ea4ef94..f3d46cc 100644
+--- a/gzexe.in
++++ b/gzexe.in
+@@ -127,6 +127,7 @@ for i do
+     tmp=`mktemp "${dir}gzexeXXXXXXXXX"`
+   else
+     tmp=${dir}gzexe$$
++    (umask 77; set -C; > "$tmp")
+   fi && { cp -p "$file" "$tmp" 2>/dev/null || cp "$file" "$tmp"; } || {
+     res=$?
+     printf >&2 '%s\n' "$0: cannot copy $file"
+diff --git a/zdiff.in b/zdiff.in
+index 289e466..53266df 100644
+--- a/zdiff.in
++++ b/zdiff.in
+@@ -156,12 +156,11 @@ case $file2 in
+                           *) TMPDIR=/tmp/;;
+                         esac
+                         if command -v mktemp >/dev/null 2>&1; then
+-                          tmp=`mktemp "${TMPDIR}zdiffXXXXXXXXX"` ||
+-                            exit 2
++                          tmp=`mktemp "${TMPDIR}zdiffXXXXXXXXX"`
+                         else
+-                          set -C
+                           tmp=${TMPDIR}zdiff$$
+-                        fi
++                          (umask 77; set -C; > "$tmp")
++                        fi &&
+                         'gzip' -cdfq -- "$file2" > "$tmp" || exit 2
+                         gzip_status=$(
+                           exec 4>&1
+-- 
+cgit v1.2.3
diff --git a/pkgs/by-name/gz/gzip/CVE-2026-41992.patch b/pkgs/by-name/gz/gzip/CVE-2026-41992.patch
new file mode 100644
index 000000000000..f7576a2b7872
--- /dev/null
+++ b/pkgs/by-name/gz/gzip/CVE-2026-41992.patch
@@ -0,0 +1,35 @@
+From 63dbf6b3b9e6e781df1a6a64e609b10e23969681 Mon Sep 17 00:00:00 2001
+From: Paul Eggert <eggert@cs.ucla.edu>
+Date: Wed, 15 Apr 2026 12:00:17 -0700
+Subject: gzip: don’t mishandle .lzh after .Z
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Problem reported by Michał Majchrowicz.
+* unlzh.c (read_c_len): Clear left and right when n == 0.
+---
+ unlzh.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+(limited to 'unlzh.c')
+
+diff --git a/unlzh.c b/unlzh.c
+index 3320196..a6cf109 100644
+--- a/unlzh.c
++++ b/unlzh.c
+@@ -232,6 +232,12 @@ read_c_len ()
+         c = getbits(CBIT);
+         for (i = 0; i < NC; i++) c_len[i] = 0;
+         for (i = 0; i < 4096; i++) c_table[i] = c;
++
++        /* Needed in case LEFT and RIGHT are reused from a previous
++           LZW decompression.  It may be overkill to clear all of both
++           arrays, but nobody has had time to analyze this carefully.  */
++        memzero(left, (2 * NC - 1) * sizeof *left);
++        memzero(right, (2 * NC - 1) * sizeof *left);
+     } else {
+         i = 0;
+         while (i < n) {
+-- 
+cgit v1.3
diff --git a/pkgs/by-name/gz/gzip/package.nix b/pkgs/by-name/gz/gzip/package.nix
new file mode 100644
index 000000000000..d66f994b2796
--- /dev/null
+++ b/pkgs/by-name/gz/gzip/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  updateAutotoolsGnuConfigScriptsHook,
+  runtimeShellPackage,
+  # Tests
+  gzip,
+  less,
+  perl,
+}:
+
+# Note: this package is used for bootstrapping fetchurl, and thus
+# cannot use fetchpatch! All mutable patches (generated by GitHub or
+# cgit) that are needed here should be included directly in Nixpkgs as
+# files.
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gzip";
+  version = "1.14";
+
+  src = fetchurl {
+    url = "mirror://gnu/gzip/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Aae4gb0iC/32Ffl7hxj4C9/T9q3ThbmT3Pbv0U6MCsY=";
+  };
+
+  patches = [
+    ./0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
+    ./CVE-2026-41991.patch
+    ./CVE-2026-41992.patch
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "info"
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  buildInputs = [ runtimeShellPackage ];
+
+  strictDeps = true;
+
+  makeFlags = [
+    "SHELL=/bin/sh"
+    "GREP=grep"
+    # gzip 1.12 doesn't build `zless` unless it can find `less`, but we
+    # can avoid having `less` as a build input if we just override these.
+    "ZLESS_MAN=zless.1"
+    "ZLESS_PROG=zless"
+  ];
+
+  env = lib.optionalAttrs (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_32) {
+    NIX_CFLAGS_LINK = "-no-pie";
+  };
+
+  nativeCheckInputs = [
+    less
+    perl
+  ];
+  doCheck = false;
+
+  # Many gzip executables are shell scripts that depend upon other gzip
+  # executables being in $PATH.  Rather than try to re-write all the
+  # internal cross-references, just add $out/bin to PATH at the top of
+  # all the executables that are shell scripts.
+  preFixup = ''
+    sed -i '1{;/#!\/bin\/sh/aPATH="'$out'/bin:$PATH"
+    }' $out/bin/*
+  ''
+  # avoid wrapping the actual executable on cygwin because changing the
+  # extension will break dll linking
+  + lib.optionalString stdenv.hostPlatform.isCygwin ''
+    mv $out/bin/{,.}gzip.exe
+    ln -s .gzip.exe $out/bin/gzip
+  '';
+
+  passthru.tests.makecheck = gzip.overrideAttrs { doCheck = true; };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://www.gnu.org/software/gzip/";
+    description = "GNU zip compression program";
+    longDescription = ''
+      gzip (GNU zip) is a popular data compression program written by
+      Jean-loup Gailly for the GNU project.  Mark Adler wrote the
+      decompression part.
+
+      We developed this program as a replacement for compress because of
+      the Unisys and IBM patents covering the LZW algorithm used by
+      compress.  These patents made it impossible for us to use compress,
+      and we needed a replacement.  The superior compression ratio of gzip
+      is just a bonus.
+    '';
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "gzip";
+    maintainers = [ lib.maintainers.mdaniels5757 ];
+  };
+})
diff --git a/pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch b/pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
deleted file mode 100644
index bc524cc4f8bf..000000000000
--- a/pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 96c1a24911e6992ab4e98354b7ae9077b852cac3 Mon Sep 17 00:00:00 2001
-From: h7x4 <h7x4@nani.wtf>
-Date: Fri, 7 Aug 2026 16:24:51 +0900
-Subject: [PATCH] Don't add timestamps when `$GZIP_NO_TIMESTAMPS` is set
-
-This patch is a nixpkgs specific change that makes gzip set its `-n`
-flag whenever `$GZIP_NO_TIMESTAMPS` is set. This envvar is typically set
-by stdenv's `setup.sh` to stop gzip from adding timestamps to archive
-headers.
-
-See https://github.com/NixOS/nixpkgs/issues/86348
-
-Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
----
- gzip.c          | 4 ++--
- tests/timestamp | 1 +
- 2 files changed, 3 insertions(+), 2 deletions(-)
-
-diff --git a/gzip.c b/gzip.c
-index 914247d..084b361 100644
---- a/gzip.c
-+++ b/gzip.c
-@@ -586,8 +586,8 @@ int main (int argc, char **argv)
-     /* By default, save name and timestamp on compression but do not
-      * restore them on decompression.
-      */
--    if (no_time < 0) no_time = decompress;
--    if (no_name < 0) no_name = decompress;
-+    if (no_time < 0) no_time = decompress || getenv("GZIP_NO_TIMESTAMPS") != NULL;
-+    if (no_name < 0) no_name = decompress || getenv("GZIP_NO_TIMESTAMPS") != NULL;
- 
-     file_count = argc - optind;
- 
-diff --git a/tests/timestamp b/tests/timestamp
-index ab1ca50..3a734ac 100755
---- a/tests/timestamp
-+++ b/tests/timestamp
-@@ -22,6 +22,7 @@
- TZ=UTC0
- export TZ
- oldIFS=$IFS
-+unset GZIP_NO_TIMESTAMPS
- 
- # On platforms supporting timestamps outside gzip's range,
- # test that gzip warns when converting them to gzip format.
--- 
-2.54.0
-
diff --git a/pkgs/tools/compression/gzip/CVE-2026-41991.patch b/pkgs/tools/compression/gzip/CVE-2026-41991.patch
deleted file mode 100644
index 657d8553bcd2..000000000000
--- a/pkgs/tools/compression/gzip/CVE-2026-41991.patch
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
diff --git a/pkgs/tools/compression/gzip/CVE-2026-41992.patch b/pkgs/tools/compression/gzip/CVE-2026-41992.patch
deleted file mode 100644
index f7576a2b7872..000000000000
--- a/pkgs/tools/compression/gzip/CVE-2026-41992.patch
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
diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
deleted file mode 100644
index d66f994b2796..000000000000
--- a/pkgs/tools/compression/gzip/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  updateAutotoolsGnuConfigScriptsHook,
-  runtimeShellPackage,
-  # Tests
-  gzip,
-  less,
-  perl,
-}:
-
-# Note: this package is used for bootstrapping fetchurl, and thus
-# cannot use fetchpatch! All mutable patches (generated by GitHub or
-# cgit) that are needed here should be included directly in Nixpkgs as
-# files.
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gzip";
-  version = "1.14";
-
-  src = fetchurl {
-    url = "mirror://gnu/gzip/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Aae4gb0iC/32Ffl7hxj4C9/T9q3ThbmT3Pbv0U6MCsY=";
-  };
-
-  patches = [
-    ./0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
-    ./CVE-2026-41991.patch
-    ./CVE-2026-41992.patch
-  ];
-
-  outputs = [
-    "out"
-    "man"
-    "info"
-  ];
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
-  buildInputs = [ runtimeShellPackage ];
-
-  strictDeps = true;
-
-  makeFlags = [
-    "SHELL=/bin/sh"
-    "GREP=grep"
-    # gzip 1.12 doesn't build `zless` unless it can find `less`, but we
-    # can avoid having `less` as a build input if we just override these.
-    "ZLESS_MAN=zless.1"
-    "ZLESS_PROG=zless"
-  ];
-
-  env = lib.optionalAttrs (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_32) {
-    NIX_CFLAGS_LINK = "-no-pie";
-  };
-
-  nativeCheckInputs = [
-    less
-    perl
-  ];
-  doCheck = false;
-
-  # Many gzip executables are shell scripts that depend upon other gzip
-  # executables being in $PATH.  Rather than try to re-write all the
-  # internal cross-references, just add $out/bin to PATH at the top of
-  # all the executables that are shell scripts.
-  preFixup = ''
-    sed -i '1{;/#!\/bin\/sh/aPATH="'$out'/bin:$PATH"
-    }' $out/bin/*
-  ''
-  # avoid wrapping the actual executable on cygwin because changing the
-  # extension will break dll linking
-  + lib.optionalString stdenv.hostPlatform.isCygwin ''
-    mv $out/bin/{,.}gzip.exe
-    ln -s .gzip.exe $out/bin/gzip
-  '';
-
-  passthru.tests.makecheck = gzip.overrideAttrs { doCheck = true; };
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://www.gnu.org/software/gzip/";
-    description = "GNU zip compression program";
-    longDescription = ''
-      gzip (GNU zip) is a popular data compression program written by
-      Jean-loup Gailly for the GNU project.  Mark Adler wrote the
-      decompression part.
-
-      We developed this program as a replacement for compress because of
-      the Unisys and IBM patents covering the LZW algorithm used by
-      compress.  These patents made it impossible for us to use compress,
-      and we needed a replacement.  The superior compression ratio of gzip
-      is just a bonus.
-    '';
-    platforms = lib.platforms.all;
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "gzip";
-    maintainers = [ lib.maintainers.mdaniels5757 ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c98ea37d5d42..3e8a3d6b8f3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2150,8 +2150,6 @@ with pkgs;
 
   gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
 
-  gzip = callPackage ../tools/compression/gzip { };
-
   haskell-language-server =
     callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix
       { };
