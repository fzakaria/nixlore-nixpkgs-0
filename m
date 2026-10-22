From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "ld-wrapper.sh: Fix the fix for #454199 & add a fast path to symlink resolution"
Date: Thu, 22 Oct 2026 13:29:48 +0000
Message-ID: <577372.patch.db3fab999cb6@nixpkgs.nixlore.dev>
In-Reply-To: <577372@nixpkgs.nixlore.dev>
References: <577372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577372/commits/db3fab999cb61c8cd0f03589576f0098e0d3a9e7
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bintools-wrapper/ld-wrapper.sh            | 19 +++----------
 pkgs/test/cc-wrapper/default.nix              | 27 -------------------
 2 files changed, 3 insertions(+), 43 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index 433cf7971186..ae76e7a223f7 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -207,32 +207,19 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
         # If it is outside the store, resolve symlinks step by step until it falls
         # into the store or it becomes not a symlink.
         # Always canonicalize the path before checking it is in the store or not.
-        # Fast path: an already-canonical absolute path (the overwhelmingly
-        # common case, e.g. /nix/store/...-foo/lib) is returned unchanged by
-        # realpath -s, so skip the fork+exec and just check existence.
-        if [[ "$dir" == /* && "$dir" != *'//'* && "$dir" != *'/./'* && "$dir" != *'/../'* \
-              && "$dir" != */ && "$dir" != */. && "$dir" != */.. ]]; then
-            if ! [ -e "$dir" ]; then continue; fi
-        elif dir2=$(realpath -s "$dir"); then
+        if dir2=$(realpath -s "$dir"); then
             dir="$dir2"
         else
             continue
         fi
-        symlinkDepth=0
         while [ -z "${rpaths[$dir]:-}" ] && [[ "$dir" != "${NIX_STORE:-}"/* ]] && [ -L "$dir" ]; do
-            (( ++symlinkDepth > 40 )) && break
             if dir2=$(readlink "$dir"); then
-                # A relative link target is relative to the directory containing
-                # the link, not to our working directory.
-                case "$dir2" in
-                    /*) dir="$dir2" ;;
-                    *) dir="${dir%/*}/$dir2" ;;
-                esac
+                dir="dir2"
             else
                 break
             fi
             if dir2=$(realpath -s "$dir"); then
-                dir="$dir2"
+                dir="dir2"
             else
                 break
             fi
diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index 032ed7a64c31..9dc3413f0e04 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -23,17 +23,6 @@ let
   CC = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}cc"}";
   CXX = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}c++"}";
   READELF = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}readelf"}";
-  # ld-wrapper only computes an rpath for ELF shared libraries.
-  rpathWorking = stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic;
-  # A shared library in a store path of its own, so that only ld-wrapper's
-  # rpath logic can put its directory into the rpath.
-  fooLib = stdenv.mkDerivation {
-    name = "cc-wrapper-test-libfoo";
-    buildCommand = ''
-      mkdir -p $out/lib
-      $CC -shared -DVALUE=42 -o $out/lib/libfoo.so ${./foo.c}
-    '';
-  };
 in
 stdenv.mkDerivation {
   pname = "cc-wrapper-test-${stdenv.cc.cc.pname}${libcxxStdenvSuffix}";
@@ -154,22 +143,6 @@ stdenv.mkDerivation {
     NIX_LDFLAGS="-L$NIX_BUILD_TOP/foo/lib -rpath $NIX_BUILD_TOP/foo/lib" ${CC} -lfoo -o ldflags-check ${./ldflags-main.c}
     ${emulator} ./ldflags-check
 
-    ${lib.optionalString rpathWorking ''
-      # Regression test for https://github.com/NixOS/nixpkgs/pull/566486
-      echo "checking whether ld-wrapper follows -L symlinks into the store for the rpath... " >&2
-      mkdir links
-      ln -s ${fooLib}/lib links/foo-abs
-      # A relative target resolves against the link's directory, which is not
-      # the working directory.
-      mkdir links/sub
-      ln -s ../foo-abs links/sub/foo-rel
-      for link in links/foo-abs links/sub/foo-rel; do
-        ${CC} -L"$NIX_BUILD_TOP/$link" -lfoo -o symlink-rpath-check ${./ldflags-main.c}
-        ${READELF} -d symlink-rpath-check | grep -F "${fooLib}/lib"
-        ${emulator} ./symlink-rpath-check
-      done
-    ''}
-
     echo "Check whether -nostdinc and -nostdinc++ is handled correctly" >&2
     mkdir -p std-include
     cp ${./stdio.h} std-include/stdio.h
