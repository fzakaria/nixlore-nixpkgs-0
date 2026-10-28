From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bintools-wrapper: resolve library directories as the kernel does
Date: Wed, 28 Oct 2026 21:30:33 +0000
Message-ID: <580240.patch.d412239c39cc@nixpkgs.nixlore.dev>
In-Reply-To: <580240@nixpkgs.nixlore.dev>
References: <580240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580240/commits/d412239c39cc27ebc6c9a9dedb4ebc7495a8c28b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To decide whether a library directory is in the store, and so belongs in
the rpath, ld-wrapper canonicalizes its path with `realpath -s`, and
then, while it is outside the store, follows it if it is a symlink.  But
the linker searches the directory the kernel resolves the path to, and
the kernel follows each symlink in the path, including those of
ancestor directories, before going on to the next component, so `..`
applies to the target of a symlink.  So ld-wrapper got these wrong:

- A symlink into the store, as in -L/build/link with /build/link
  pointing to /nix/store/...-foo/lib: after following it, ld-wrapper set
  dir to the literal string "dir2" rather than "$dir2", so it never
  added /nix/store/...-foo/lib to the rpath.  It would also have
  resolved a relative target against the current directory, rather than
  the directory containing the symlink.

- A symlink into the store from an ancestor directory, as in
  -L/build/link/lib with /build/link pointing to /nix/store/...-foo: the
  path is not a symlink itself, so ld-wrapper treated it as outside the
  store.

- A `..` after a symlink, as in -L/build/link/../lib with /build/link
  pointing to /nix/store/...-foo/bin: `realpath -s` removed link/..
  without following link, so ld-wrapper looked at /build/lib instead of
  /nix/store/...-foo/lib.  The same goes for a symlink in the store,
  where the result can be a different store path than the one the
  linker searched.

Instead, resolve the path one component at a time, with a new
resolveLibDir function, following each symlink as the kernel does.  But
in the store, still keep a symlink that is not followed by `..` as it is,
since resolving symlinks between store paths would refer to their
targets instead of the store paths given (#454199).  And never resolve
the store or its ancestors, as `realpath -s` did not, so that the store
is still recognized when /nix is a symlink, which Nix allows with
NIX_IGNORE_SYMLINK_STORE.  Like the linker, and as `realpath -s` did,
take a relative path, as in `ld -L lib`, from the working directory.

As a result, ld-wrapper also no longer runs `realpath` for every library
directory, which it has since #472652, slowing down every link
(#545973).  It runs `readlink` only to follow a symlink.  Linking an
empty C program now starts 7 processes instead of 15.

Test all of these cases, including the tests from #566486 for symlinks
with absolute and relative targets, and test that ld-wrapper keeps a
symlink between store paths in the rpath, that it recognizes a store
whose parent is a symlink, and that it resolves relative directories
from the working directory.

Co-authored-by: Robert Hensing <robert@roberthensing.nl>
Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 88c2064d4b7f8a3511f7a5c46be323338e8e776b)
---
 .../bintools-wrapper/ld-wrapper.sh            | 25 ++-----
 pkgs/build-support/wrapper-common/utils.bash  | 55 ++++++++++++++
 pkgs/test/cc-wrapper/default.nix              | 75 +++++++++++++++++++
 3 files changed, 135 insertions(+), 20 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index ae76e7a223f7..75a80a0a55d5 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -202,28 +202,13 @@ if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; t
     # the link time chosen objects will be those of runtime linking.
     declare -A rpaths
     for dir in ${libDirs+"${libDirs[@]}"}; do
-        # If the path is in the store, do not resolve any symlinks and add it to the rpath.
-        # Resolving symlinks in the store breaks bootstrapping, see issue #454199.
-        # If it is outside the store, resolve symlinks step by step until it falls
-        # into the store or it becomes not a symlink.
-        # Always canonicalize the path before checking it is in the store or not.
-        if dir2=$(realpath -s "$dir"); then
-            dir="$dir2"
-        else
+        # Find where the directory is, following symlinks outside the store,
+        # and in it only where needed; see resolveLibDir.  Skip directories
+        # that do not exist, in which the linker cannot find libraries either.
+        if ! [ -d "$dir" ] || ! resolveLibDir "$dir"; then
             continue
         fi
-        while [ -z "${rpaths[$dir]:-}" ] && [[ "$dir" != "${NIX_STORE:-}"/* ]] && [ -L "$dir" ]; do
-            if dir2=$(readlink "$dir"); then
-                dir="dir2"
-            else
-                break
-            fi
-            if dir2=$(realpath -s "$dir"); then
-                dir="dir2"
-            else
-                break
-            fi
-        done
+        dir="$resolvedPath"
         # If the path turns out to be outside the store, we do not add it to rpath.
         # This typically happens for libraries in /tmp that are later
         # copied to $out/lib. If not, we're screwed.
diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index c9870d1b4d41..3f4592879ef9 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -150,6 +150,61 @@ expandResponseParams() {
     done
 }
 
+# Resolve the path $1 of a library directory, which like the linker
+# takes a relative path from the working directory, to the directory the
+# linker searches, as far as needed to tell whether it is in the store,
+# and where.  Like the kernel, follow each symlink before going on to the
+# next component, so that symlinks in ancestor directories count, and `..`
+# applies to the target of a symlink rather than removing it.  But in the
+# store, keep symlinks that are not followed by `..` as they are, since
+# resolving symlinks between store paths would refer to their targets
+# instead (see issue #454199).  The result is stored in resolvedPath.
+# Fails if there are too many symlinks.
+resolveLibDir() {
+    local rest="$1/" component link target links=0
+    if [[ "$rest" != /* ]]; then
+        rest="$PWD/$rest"
+    fi
+    resolvedPath=
+    while [[ -n "$rest" ]]; do
+        component="${rest%%/*}"
+        rest="${rest#*/}"
+        case "$component" in
+            "" | .) continue ;;
+            ..)
+                if [[ -L "$resolvedPath" ]]; then
+                    # Follow it, then apply this `..` to its target.
+                    link="$resolvedPath"
+                    resolvedPath="${resolvedPath%/*}"
+                    rest="../$rest"
+                else
+                    resolvedPath="${resolvedPath%/*}"
+                    continue
+                fi
+                ;;
+            *)
+                link="$resolvedPath/$component"
+                # Keep a symlink in the store unless `..` follows it, and
+                # never resolve the store or its ancestors, which may be
+                # symlinks (NIX_IGNORE_SYMLINK_STORE).
+                if [[ "$link" == "${NIX_STORE:-}"/* || "${NIX_STORE:-}/" == "$link"/* || ! -L "$link" ]]; then
+                    resolvedPath="$link"
+                    continue
+                fi
+                ;;
+        esac
+        (( ++links <= 40 )) || return 1
+        target=$(readlink "$link") || return 1
+        # A relative target is relative to the directory containing the
+        # link, which is now resolvedPath.
+        if [[ "$target" == /* ]]; then
+            resolvedPath=
+        fi
+        rest="$target/$rest"
+    done
+    resolvedPath="${resolvedPath:-/}"
+}
+
 checkLinkType() {
     local arg
     type="dynamic"
diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
index 9dc3413f0e04..ed3a57abd6ff 100644
--- a/pkgs/test/cc-wrapper/default.nix
+++ b/pkgs/test/cc-wrapper/default.nix
@@ -23,6 +23,26 @@ let
   CC = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}cc"}";
   CXX = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}c++"}";
   READELF = "PATH= ${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}readelf"}";
+  # ld-wrapper only computes an rpath for ELF shared libraries.
+  rpathWorking = stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic;
+  # A shared library in a store path of its own, so that only ld-wrapper's
+  # rpath logic can put its directory into the rpath.
+  fooLib = stdenv.mkDerivation {
+    name = "cc-wrapper-test-libfoo";
+    buildCommand = ''
+      mkdir -p $out/lib
+      $CC -shared -DVALUE=42 -o $out/lib/libfoo.so ${./foo.c}
+    '';
+  };
+  # A store path whose lib and sub are symlinks to fooLib's lib.
+  fooLinks = stdenv.mkDerivation {
+    name = "cc-wrapper-test-libfoo-links";
+    buildCommand = ''
+      mkdir $out
+      ln -s ${fooLib}/lib $out/lib
+      ln -s ${fooLib}/lib $out/sub
+    '';
+  };
 in
 stdenv.mkDerivation {
   pname = "cc-wrapper-test-${stdenv.cc.cc.pname}${libcxxStdenvSuffix}";
@@ -143,6 +163,61 @@ stdenv.mkDerivation {
     NIX_LDFLAGS="-L$NIX_BUILD_TOP/foo/lib -rpath $NIX_BUILD_TOP/foo/lib" ${CC} -lfoo -o ldflags-check ${./ldflags-main.c}
     ${emulator} ./ldflags-check
 
+    ${lib.optionalString rpathWorking ''
+      echo "checking whether ld-wrapper follows -L symlinks into the store for the rpath... " >&2
+      mkdir links
+      ln -s ${fooLib}/lib links/foo-abs
+      # A relative target resolves against the link's directory, which is not
+      # the working directory.
+      mkdir links/sub
+      ln -s ../foo-abs links/sub/foo-rel
+      ln -s ${fooLib} links/foo-pkg
+      # The kernel follows each symlink, including those of ancestor
+      # directories, before going on, so .. applies to the symlink's target.
+      # So these are all fooLib's lib, even ${fooLinks}/sub/../lib, unlike
+      # ${fooLinks}/lib.
+      for dir in "$NIX_BUILD_TOP/links/foo-abs" "$NIX_BUILD_TOP/links/sub/foo-rel" \
+          "$NIX_BUILD_TOP/links/foo-pkg/lib" "$NIX_BUILD_TOP/links/foo-abs/../lib" \
+          "${fooLinks}/sub/../lib"; do
+        ${CC} -L"$dir" -lfoo -o symlink-rpath-check ${./ldflags-main.c}
+        ${READELF} -d symlink-rpath-check | grep -F "${fooLib}/lib"
+        ${emulator} ./symlink-rpath-check
+      done
+
+      echo "checking whether ld-wrapper keeps symlinks between store paths in the rpath... " >&2
+      # Resolving them adds references to their targets (issue #454199).
+      ${CC} -L${fooLinks}/lib -lfoo -o store-symlink-rpath-check ${./ldflags-main.c}
+      ${READELF} -d store-symlink-rpath-check | grep -F "${fooLinks}/lib"
+      ! ${READELF} -d store-symlink-rpath-check | grep -F "${fooLib}/lib"
+      ${emulator} ./store-symlink-rpath-check
+
+      echo "checking whether ld-wrapper recognizes a store whose parent is a symlink... " >&2
+      # As when /nix is a symlink, which NIX_IGNORE_SYMLINK_STORE allows.  The
+      # compiler is outside this store, so do not enforce purity.
+      mkdir -p fake/real/store/foo
+      cp -r ${fooLib}/lib fake/real/store/foo/lib
+      ln -s real fake/nix
+      ln -s "$NIX_BUILD_TOP/fake/nix/store/foo/lib" links/fake-store
+      for dir in "$NIX_BUILD_TOP/fake/nix/store/foo/lib" "$NIX_BUILD_TOP/links/fake-store"; do
+        NIX_ENFORCE_PURITY= NIX_STORE="$NIX_BUILD_TOP/fake/nix/store" ${CC} -L"$dir" -lfoo -o fake-store-rpath-check ${./ldflags-main.c}
+        ${READELF} -d fake-store-rpath-check | grep -F "$NIX_BUILD_TOP/fake/nix/store/foo/lib"
+      done
+
+      echo "checking whether ld-wrapper resolves relative -L directories from the working directory... " >&2
+      # gcc joins -L with a relative directory, which ld-wrapper ignores, so
+      # pass them to ld separately, as a direct call to ld might.
+      checkRelative() {
+        (cd "$1" && ${CC} -Wl,-L,"$2" -lfoo -o "$NIX_BUILD_TOP/relative-rpath-check" ${./ldflags-main.c})
+        ${READELF} -d relative-rpath-check | grep -F "${fooLib}/lib"
+        ${emulator} ./relative-rpath-check
+      }
+      checkRelative ${fooLib} lib
+      checkRelative ${fooLib} ./lib
+      checkRelative ${fooLib}/lib .
+      checkRelative "$NIX_BUILD_TOP/links" foo-abs
+      checkRelative "$NIX_BUILD_TOP/links/sub" foo-rel
+    ''}
+
     echo "Check whether -nostdinc and -nostdinc++ is handled correctly" >&2
     mkdir -p std-include
     cp ${./stdio.h} std-include/stdio.h
