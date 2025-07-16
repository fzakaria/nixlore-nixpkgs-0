From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] fixDarwinDylibNames: move to by-name
Date: Wed, 16 Jul 2025 20:24:37 +0000
Message-ID: <425903.patch.8fcc8a39fde3@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/8fcc8a39fde3011630638a06f87673b4d1b1e70f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/fix-darwin-dylib-names.sh     | 43 -------------------
 pkgs/by-name/fi/fixDarwinDylibNames/hook.sh   | 43 +++++++++++++++++++
 .../fi/fixDarwinDylibNames/package.nix        | 13 ++++++
 pkgs/top-level/all-packages.nix               |  6 ---
 4 files changed, 56 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
 create mode 100644 pkgs/by-name/fi/fixDarwinDylibNames/hook.sh
 create mode 100644 pkgs/by-name/fi/fixDarwinDylibNames/package.nix

diff --git a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh b/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
deleted file mode 100644
index 0b03460eacb6..000000000000
--- a/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-# On macOS, binaries refer to dynamic library dependencies using
-# either relative paths (e.g. "libicudata.dylib", searched relative to
-# $DYLD_LIBRARY_PATH) or absolute paths
-# (e.g. "/nix/store/.../lib/libicudata.dylib").  In Nix, the latter is
-# preferred since it allows programs to just work.  When linking
-# against a library (e.g. "-licudata"), the linker uses the install
-# name embedded in the dylib (which can be shown using "otool -D").
-# Most packages create dylibs with absolute install names, but some do
-# not.  This setup hook fixes dylibs by setting their install names to
-# their absolute path (using "install_name_tool -id").  It also
-# rewrites references in other dylibs to absolute paths.
-
-fixupOutputHooks+=('fixDarwinDylibNamesIn $prefix')
-
-fixDarwinDylibNames() {
-    local flags=()
-    local old_id
-
-    for fn in "$@"; do
-        flags+=(-change "$(basename "$fn")" "$fn")
-    done
-
-    for fn in "$@"; do
-        if [ -L "$fn" ]; then continue; fi
-        echo "$fn: fixing dylib"
-        set +e
-        int_out=$(@targetPrefix@install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
-        result=$?
-        set -e
-        if [ "$result" -ne 0 ] &&
-            ! grep -q -e "shared library stub file and can't be changed" \
-                      -e "is not a Mach-O file" <<< "$int_out"
-        then
-            echo "$int_out" >&2
-            exit "$result"
-        fi
-    done
-}
-
-fixDarwinDylibNamesIn() {
-    local dir="$1"
-    fixDarwinDylibNames $(find "$dir" -name "*.dylib" -o -name "*.so" -o -name "*.so.*")
-}
diff --git a/pkgs/by-name/fi/fixDarwinDylibNames/hook.sh b/pkgs/by-name/fi/fixDarwinDylibNames/hook.sh
new file mode 100644
index 000000000000..0b03460eacb6
--- /dev/null
+++ b/pkgs/by-name/fi/fixDarwinDylibNames/hook.sh
@@ -0,0 +1,43 @@
+# On macOS, binaries refer to dynamic library dependencies using
+# either relative paths (e.g. "libicudata.dylib", searched relative to
+# $DYLD_LIBRARY_PATH) or absolute paths
+# (e.g. "/nix/store/.../lib/libicudata.dylib").  In Nix, the latter is
+# preferred since it allows programs to just work.  When linking
+# against a library (e.g. "-licudata"), the linker uses the install
+# name embedded in the dylib (which can be shown using "otool -D").
+# Most packages create dylibs with absolute install names, but some do
+# not.  This setup hook fixes dylibs by setting their install names to
+# their absolute path (using "install_name_tool -id").  It also
+# rewrites references in other dylibs to absolute paths.
+
+fixupOutputHooks+=('fixDarwinDylibNamesIn $prefix')
+
+fixDarwinDylibNames() {
+    local flags=()
+    local old_id
+
+    for fn in "$@"; do
+        flags+=(-change "$(basename "$fn")" "$fn")
+    done
+
+    for fn in "$@"; do
+        if [ -L "$fn" ]; then continue; fi
+        echo "$fn: fixing dylib"
+        set +e
+        int_out=$(@targetPrefix@install_name_tool -id "$fn" "${flags[@]}" "$fn" 2>&1)
+        result=$?
+        set -e
+        if [ "$result" -ne 0 ] &&
+            ! grep -q -e "shared library stub file and can't be changed" \
+                      -e "is not a Mach-O file" <<< "$int_out"
+        then
+            echo "$int_out" >&2
+            exit "$result"
+        fi
+    done
+}
+
+fixDarwinDylibNamesIn() {
+    local dir="$1"
+    fixDarwinDylibNames $(find "$dir" -name "*.dylib" -o -name "*.so" -o -name "*.so.*")
+}
diff --git a/pkgs/by-name/fi/fixDarwinDylibNames/package.nix b/pkgs/by-name/fi/fixDarwinDylibNames/package.nix
new file mode 100644
index 000000000000..62956b1d2c55
--- /dev/null
+++ b/pkgs/by-name/fi/fixDarwinDylibNames/package.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  darwin,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "fix-darwin-dylib-names-hook";
+  substitutions = {
+    inherit (darwin.binutils) targetPrefix;
+  };
+  meta.platforms = lib.platforms.darwin;
+} ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4cd9d42cc99..61f8ae12fb28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -794,12 +794,6 @@ with pkgs;
 
   inherit (lib.systems) platforms;
 
-  fixDarwinDylibNames = makeSetupHook {
-    name = "fix-darwin-dylib-names-hook";
-    substitutions = { inherit (darwin.binutils) targetPrefix; };
-    meta.platforms = lib.platforms.darwin;
-  } ../build-support/setup-hooks/fix-darwin-dylib-names.sh;
-
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
   desktopToDarwinBundle = makeSetupHook {
