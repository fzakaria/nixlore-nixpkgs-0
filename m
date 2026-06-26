From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] tests.glibc-resolution-cache: stop requiring the build sandbox
Date: Fri, 26 Jun 2026 16:52:03 +0000
Message-ID: <535735.patch.77d4a63b9e7d@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735/commits/77d4a63b9e7da072f348d1fdf10e76178f5e4317
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two fixtures bake an absolute, mutable, non-store directory into a
RUNPATH at build time which the test then manipulates at run time, so
the fixture build and the test have to agree on the literal path. They
used /build, the sandbox build root, which only exists when sandboxing
is on: under `--option sandbox false` NIX_BUILD_TOP is a directory under
TMPDIR, and the test's mkdir instead tries to create /build at the
filesystem root and fails with EACCES, for a reason with nothing to do
with what is being tested.

Use /tmp, which a probe confirms is writable both inside the sandbox and
outside it, and hoist both paths into let bindings so the fixture and
the test cannot drift apart.

Clear each directory before use as well. Without the sandbox /tmp is
shared between runs, and a directory left behind by an earlier run would
stop patchelf emitting the "?" search hint for the one that is supposed
to be missing, breaking the assertion that depends on it in a way that
would read as a loader bug.

Assisted-by: Claude Code (Claude Opus 5)
Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/test/glibc-resolution-cache/default.nix | 51 ++++++++++++--------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/pkgs/test/glibc-resolution-cache/default.nix b/pkgs/test/glibc-resolution-cache/default.nix
index 5df5e718c781..3d4e58de00c0 100644
--- a/pkgs/test/glibc-resolution-cache/default.nix
+++ b/pkgs/test/glibc-resolution-cache/default.nix
@@ -31,9 +31,9 @@
 # mutable absolute directory, for which patchelf 0.19.1 emits no hint at all
 # when the soname is absent. Neither directory is in the store, so glibc must
 # decline the cache for both objects and preserve first-match semantics when
-# the directory is populated later. Both rely on the sandbox build root being
-# /build for the fixture build and this test, like the LD_DEBUG assumption
-# above.
+# the directory is populated later. Both bake an absolute path that the
+# fixture build and this test have to agree on, so they use /tmp, which is
+# writable whether or not the build is sandboxed.
 #
 # Declining the cache on any non-store component means those two fixtures
 # never reach the loader's "?" branch. A fifth fixture does: its RUNPATH pairs
@@ -66,6 +66,15 @@
 }:
 
 let
+  # Absolute, mutable, non-store directories that the fixture bakes into a
+  # RUNPATH at build time and the test manipulates at run time, so both builds
+  # must agree on the literal path. /tmp is writable inside the sandbox and out
+  # of it, unlike the sandbox build root, which only exists when sandboxing is
+  # on. Each user is cleared before use so a shared /tmp cannot leak state
+  # between runs.
+  runtimeDir = "/tmp/nixpkgs-ld-cache-test-runtime";
+  existingDir = "/tmp/nixpkgs-ld-cache-test-existing";
+
   # An ordinary stdenv build. Nothing here is specific to the cache: the note
   # (when enabled) is written by the normal fixup hooks, and the interpreter is
   # whatever the default stdenv uses.
@@ -216,17 +225,19 @@ let
         # Prepend a directory that does not exist while the note is generated
         # (RPATH shrinking would drop it from the link-time RUNPATH, hence the
         # rewrite here). patchelf must record it as a "?" search hint; the
-        # outer test creates it under the shared sandbox build root /build and
-        # proves a library placed there at run time wins over the note's exact
-        # real/ entry.
-        patchelf --set-rpath "/build/ld-cache-runtime-libs:$out/lib/real" "$out/bin/prog-runtime"
+        # outer test creates it and proves a library placed there at run time
+        # wins over the note's exact real/ entry. Clear it first: with the
+        # sandbox disabled /tmp is shared, and a leftover directory from an
+        # earlier run would stop patchelf emitting the hint at all.
+        rm -rf ${runtimeDir}
+        patchelf --set-rpath "${runtimeDir}:$out/lib/real" "$out/bin/prog-runtime"
 
         # Unlike prog-runtime's missing directory, this directory exists when
         # patchelf builds the note. patchelf therefore records neither a "?"
         # hint nor a miss for it. The loader must still search it at run time
         # because an absolute non-store directory is mutable.
-        mkdir -p /build/ld-cache-existing-libs
-        patchelf --set-rpath "/build/ld-cache-existing-libs:$out/lib/real" "$out/bin/prog-mutable"
+        mkdir -p ${existingDir}
+        patchelf --set-rpath "${existingDir}:$out/lib/real" "$out/bin/prog-mutable"
       '';
     };
 
@@ -308,12 +319,12 @@ runCommand "glibc-resolution-cache-test"
     prog_runtime="$cached/bin/prog-runtime"
 
     echo "[test] patchelf records a build-time-missing dir as a '?' search hint"
-    readelf -p .note.nixos.ldcache "$prog_runtime" | grep -qF "?/build/ld-cache-runtime-libs"
+    readelf -p .note.nixos.ldcache "$prog_runtime" | grep -qF "?${runtimeDir}"
 
-    # The note exists and names real/, but /build/... is outside the store, so
-    # the loader declines the whole cache for this object. The two cases below
-    # therefore assert stock RUNPATH first-match order rather than anything
-    # about the cache; prog-origin covers the "?" branch of the cache walk.
+    # The note exists and names real/, but the hinted directory is outside the
+    # store, so the loader declines the whole cache for this object. The two
+    # cases below therefore assert stock RUNPATH first-match order rather than
+    # anything about the cache; prog-origin covers the "?" branch of the walk.
     echo "[test] a non-store RUNPATH component makes the loader decline the note"
     if { LD_DEBUG=libs "$prog_runtime" 2>&1 >/dev/null || true; } \
         | grep -q "trying cached file="; then
@@ -322,13 +333,14 @@ runCommand "glibc-resolution-cache-test"
     fi
 
     echo "[test] with the runtime dir still absent, real/ resolves (returns 7)"
+    rm -rf ${runtimeDir}
     rc=0
     "$prog_runtime" || rc=$?
     [ "$rc" -eq 7 ]
 
     echo "[test] a dir populated after note generation still wins (returns 42)"
-    mkdir -p /build/ld-cache-runtime-libs
-    cp "$cached/lib/over/libfoo.so.1" /build/ld-cache-runtime-libs/
+    mkdir -p ${runtimeDir}
+    cp "$cached/lib/over/libfoo.so.1" ${runtimeDir}/
     rc=0
     "$prog_runtime" || rc=$?
     [ "$rc" -eq 42 ]
@@ -344,14 +356,15 @@ runCommand "glibc-resolution-cache-test"
     readelf -p .note.nixos.ldcache "$prog_mutable" \
       | grep -qF "=$cached/lib/real/libfoo.so.1"
     if readelf -p .note.nixos.ldcache "$prog_mutable" \
-        | grep -qF "?/build/ld-cache-existing-libs"; then
+        | grep -qF "?${existingDir}"; then
       echo "  unexpected search hint for existing mutable directory" >&2
       exit 1
     fi
 
     echo "[test] a mutable directory populated later still wins (returns 42)"
-    mkdir -p /build/ld-cache-existing-libs
-    cp "$cached/lib/over/libfoo.so.1" /build/ld-cache-existing-libs/
+    rm -rf ${existingDir}
+    mkdir -p ${existingDir}
+    cp "$cached/lib/over/libfoo.so.1" ${existingDir}/
     rc=0
     "$prog_mutable" || rc=$?
     [ "$rc" -eq 42 ]
