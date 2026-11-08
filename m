From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] separate-debug-info: Extract hard-linked ELF files once
Date: Sun, 08 Nov 2026 16:45:01 +0000
Message-ID: <584998.patch.09534b2a1513@nixpkgs.nixlore.dev>
In-Reply-To: <584998@nixpkgs.nixlore.dev>
References: <584998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584998/commits/09534b2a1513890fb3feee3397426c611e979dd0
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook visits each path to a hard-linked ELF file and extracts the same
debug information repeatedly, warning that it overwrites the build ID.
Qt's versioned tool names expose this with four pairs of hard links.

Recognize an already extracted inode through its executable symlink.
Keep the per-name debug link for every alias, and retain the warning and
extraction for distinct files that share a build ID.

Add a regression that counts objcopy calls and checks the alias links,
the debug information, and the warning for a distinct ELF collision.

Assisted-by: OpenAI Codex (gpt-6.1-sol)
---
 .../setup-hooks/separate-debug-info.sh        | 13 ++++--
 pkgs/test/stdenv/hooks.nix                    | 42 +++++++++++++++++++
 2 files changed, 51 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index 32c9b1a2cba6..3d64e0b09f68 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -62,9 +62,6 @@ _separateDebugInfo() {
         fi
 
 
-        # Extract the debug info.
-        echo "separating debug info from $i (build ID $id)"
-
         local debuginfoDir="$dst/${id:0:2}"
         local buildIdPrefix="$debuginfoDir/${id:2}"
         local debuginfoFile="$buildIdPrefix.debug"
@@ -72,6 +69,14 @@ _separateDebugInfo() {
         local sourceSymlink="$buildIdPrefix.source"
         local sourceOverlaySymlink="$buildIdPrefix.sourceoverlay"
 
+        if [ -f "$debuginfoFile" ] && [ "$i" -ef "$executableSymlink" ]; then
+            ln -sfn "$debuginfoFile" "$dst/../$(basename "$i")"
+            continue
+        fi
+
+        # Extract the debug info.
+        echo "separating debug info from $i (build ID $id)"
+
         mkdir -p "$debuginfoDir"
 
         if [ -f "$debuginfoFile" ]; then
@@ -82,7 +87,7 @@ _separateDebugInfo() {
         # architecture than we're building for.  (This happens with
         # firmware blobs in QEMU.)
         if $OBJCOPY --only-keep-debug "$i" "$debuginfoFile"; then
-            # If we succeeded, also a create a symlink <original-name>.debug.
+            # If we succeeded, also create a symlink <original-name>.
             ln -sfn "$debuginfoFile" "$dst/../$(basename "$i")"
             # also create a symlink mapping the build-id to the original elf file and the source
             # debuginfod protocol relies on it
diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index 38e17095f8fa..f6c4b0454302 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -174,4 +174,46 @@
     '';
   };
   # TODO: add strip
+  separate-debug-info =
+    pkgs.runCommandCC "test-separate-debug-info"
+      {
+        outputs = [
+          "out"
+          "debug"
+        ];
+        meta.platforms = lib.platforms.linux;
+      }
+      ''
+        source ${../../build-support/setup-hooks/separate-debug-info.sh}
+        src=
+        prefix=$out
+        id=0123456789abcdef0123456789abcdef01234567
+        export NIX_BUILD_ID_STYLE=0x$id
+        mkdir -p "$out/bin"
+        printf 'int main(void) { return 0; }\n' > a.c
+        printf 'int main(void) { return 1; }\n' > b.c
+        $CC -g a.c -o "$out/bin/a"
+        ln "$out/bin/a" "$out/bin/a-link"
+        $CC -g b.c -o "$out/bin/b"
+        ! cmp -s "$out/bin/a" "$out/bin/b"
+        $READELF -n "$out/bin/a" | grep "$id"
+        $READELF -n "$out/bin/b" | grep "$id"
+
+        realObjcopy=$OBJCOPY
+        recordObjcopy() {
+          echo "$1" >> objcopy.calls
+          "$realObjcopy" "$@"
+        }
+        OBJCOPY=recordObjcopy
+        _separateDebugInfo > hook.log
+        cat hook.log
+        test "$(wc -l < objcopy.calls)" -eq 2
+        test "$(grep -c 'multiple files with build id' hook.log)" -eq 1
+
+        debugFile="$debug/lib/debug/.build-id/01/23456789abcdef0123456789abcdef01234567.debug"
+        for name in a a-link b; do
+          test "$debug/lib/debug/$name" -ef "$debugFile"
+        done
+        $READELF --debug-dump=info "$debugFile" | grep DW_TAG_compile_unit
+      '';
 }
