From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gzip: inline handling of `$GZIP_NO_TIMESTAMPS`
Date: Sun, 09 Aug 2026 10:43:32 +0000
Message-ID: <550738.patch.90e5bacbb383@nixpkgs.nixlore.dev>
In-Reply-To: <550738@nixpkgs.nixlore.dev>
References: <550738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550738/commits/90e5bacbb383fe893750e14fdc959f39d16204b0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix |  2 +-
 pkgs/stdenv/linux/stdenv-bootstrap-tools.nix  |  2 +-
 ...tamps-when-GZIP_NO_TIMESTAMPS-is-set.patch | 48 +++++++++++++++++++
 pkgs/tools/compression/gzip/default.nix       | 14 +-----
 4 files changed, 52 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch

diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 9e1216cd2ccb..ead8343515be 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -d ${getBin bzip2}/bin/b{,un}zip2 $out/bin
       cp ${getBin cpio}/bin/cpio $out/bin
       cp ${getBin gnutar}/bin/tar $out/bin
-      cp ${getBin gzip}/bin/.gzip-wrapped $out/bin/gzip
+      cp ${getBin gzip}/bin/gzip $out/bin/gzip
       cp ${getBin pbzx}/bin/pbzx $out/bin
       cp ${getBin xz}/bin/xz $out/bin
       cp -d ${getLib bzip2}/lib/libbz2*.dylib $out/lib
diff --git a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
index eb052a915ba2..35d9dfc37dc7 100644
--- a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${gawk.out}/bin/gawk $out/bin
     cp -d ${gawk.out}/bin/awk $out/bin
     cp ${tarMinimal.out}/bin/tar $out/bin
-    cp ${gzip.out}/bin/.gzip-wrapped $out/bin/gzip
+    cp ${gzip.out}/bin/gzip $out/bin/gzip
     cp ${bzip2.bin}/bin/bzip2 $out/bin
     cp -d ${gnumake.out}/bin/* $out/bin
     cp -d ${patch}/bin/* $out/bin
diff --git a/pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch b/pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
new file mode 100644
index 000000000000..bc524cc4f8bf
--- /dev/null
+++ b/pkgs/tools/compression/gzip/0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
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
diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index 6aafcf6481df..7e6b25bb6726 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  makeShellWrapper,
   updateAutotoolsGnuConfigScriptsHook,
   runtimeShellPackage,
   # Tests
@@ -26,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    ./0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
     ./CVE-2026-41991.patch
     ./CVE-2026-41992.patch
   ];
@@ -38,10 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [
-    updateAutotoolsGnuConfigScriptsHook
-    makeShellWrapper
-  ];
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
   buildInputs = [ runtimeShellPackage ];
 
   makeFlags = [
@@ -76,13 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isCygwin ''
     mv $out/bin/{,.}gzip.exe
     ln -s .gzip.exe $out/bin/gzip
-  ''
-  # run gzip with "-n" when $GZIP_NO_TIMESTAMPS (set by stdenv's setup.sh) is set to stop gzip from adding timestamps
-  # to archive headers: https://github.com/NixOS/nixpkgs/issues/86348
-  # if changing so that there's no longer a .gzip-wrapped then update copy in make-bootstrap-tools.nix
-  + ''
-    wrapProgram $out/bin/gzip \
-      --add-flags "\''${GZIP_NO_TIMESTAMPS:+-n}"
   '';
 
   passthru.tests.makecheck = gzip.overrideAttrs { doCheck = true; };
