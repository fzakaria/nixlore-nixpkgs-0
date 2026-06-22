From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patchelf: add patchelfRelativeRpaths option to setup hook
Date: Mon, 22 Jun 2026 18:36:17 +0000
Message-ID: <534339.patch.4e50dd1ce882@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339/commits/4e50dd1ce8821dc7c9cc13043c9ebf07ba28b04d
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce `patchelfRelativeRpaths` to the `patchelf` package's setup hook. When enabled, it converts absolute Nix store RPATH entries to relative ones using `$ORIGIN/`.

This allows binaries compiled from source using `stdenv.mkDerivation` to be made relocatable during the `fixupPhase`.

Validation:
Added an integration test `tests.patchelf-relative-rpaths`. Overriding `patchelf` with the modified hook shows:

  $ nix-build -A tests.patchelf-relative-rpaths.lib-check
  $ patchelf --print-rpath result/libexec/lib-check
  $ORIGIN/../../i41qls6r4h8liynp69s848rcv7m59zlq-foo-test/lib:$ORIGIN/../../rkbip9jaw6piq9lasd531xg1l37yr8zz-bar-test-dev/lib:$ORIGIN/../../57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib

Assisted-by: Antigravity:Gemini-Pro
---
 .../au/auto-patchelf/source/auto-patchelf.py  |  7 +-
 .../tools/misc/patchelf/setup-hook.sh         | 34 +++++++++
 pkgs/test/default.nix                         |  2 +
 .../test/patchelf-relative-rpaths/default.nix | 73 +++++++++++++++++++
 4 files changed, 111 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/test/patchelf-relative-rpaths/default.nix

diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
index a126f84c80ae..3eb9f07f951b 100644
--- a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
+++ b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
@@ -427,12 +427,9 @@ def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], app
 
     if relative_rpaths:
         # Determine the store directory to identify which absolute paths can be made relative.
-        # Check NIX_STORE environment variable first, then fall back dynamically to libc_lib's grandparent
-        # (which is guaranteed to point to the store when main() is running successfully).
         store_dir_env = os.environ.get('NIX_STORE')
-        store_path = Path(store_dir_env) if store_dir_env else libc_lib.parent.parent
-        if store_path == Path('/'):
-            store_path = None
+        assert store_dir_env, "NIX_STORE environment variable is not set."
+        store_path = Path(store_dir_env)
 
         relative_rpath = []
         for r in rpath:
diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
index 8f010a3f4d0b..cdd2a34d3d71 100644
--- a/pkgs/development/tools/misc/patchelf/setup-hook.sh
+++ b/pkgs/development/tools/misc/patchelf/setup-hook.sh
@@ -16,5 +16,39 @@ patchELF() {
         if ! isELF "$i"; then continue; fi
         echo "shrinking $i"
         patchelf --shrink-rpath "$i" || true
+
+        if [[ -n "${patchelfRelativeRpaths-}" ]]; then
+            local rpath
+            if rpath=$(patchelf --print-rpath "$i") && [ -n "$rpath" ]; then
+                local store_path="${NIX_STORE:-/nix/store}"
+                local new_rpath=""
+                local r
+                local rpath_arr
+                # Split by ':'
+                IFS=':' read -r -a rpath_arr <<< "$rpath"
+                for r in "${rpath_arr[@]}"; do
+                    # Only convert to relative if both the binary and the dependency are in the store
+                    if [[ "$i" == "$store_path"/* && "$r" == "$store_path"/* ]]; then
+                        local rel
+                        rel=$(realpath -m --relative-to="$(dirname "$i")" "$r")
+                        rpath_entry='$ORIGIN/'"$rel"
+                    else
+                        rpath_entry="$r"
+                    fi
+
+                    if [ -z "$new_rpath" ]; then
+                        new_rpath="$rpath_entry"
+                    else
+                        new_rpath="$new_rpath:$rpath_entry"
+                    fi
+                done
+
+                # Check if the RPATH has actually changed to avoid redundant writes
+                if [ "$rpath" != "$new_rpath" ]; then
+                    echo "setting RPATH to: $new_rpath"
+                    patchelf --set-rpath "$new_rpath" "$i"
+                fi
+            fi
+        fi
     done < <(find "$dir" -type f -print0)
 }
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index f17a95cfe28e..c001669c5226 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -246,6 +246,8 @@ in
 
   auto-patchelf-hook-relative-rpaths = callPackage ./auto-patchelf-hook-relative-rpaths { };
 
+  patchelf-relative-rpaths = callPackage ./patchelf-relative-rpaths { };
+
   # Accumulate all passthru.tests from arrayUtilities into a single attribute set.
   arrayUtilities = recurseIntoAttrs (
     concatMapAttrs (
diff --git a/pkgs/test/patchelf-relative-rpaths/default.nix b/pkgs/test/patchelf-relative-rpaths/default.nix
new file mode 100644
index 000000000000..f0a639f03bd0
--- /dev/null
+++ b/pkgs/test/patchelf-relative-rpaths/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  tests,
+  patchelf,
+}:
+
+let
+  foo = tests.stdenv-inputs.foo;
+  bar = tests.stdenv-inputs.bar;
+
+  # A simple binary compiled from source using stdenv.mkDerivation.
+  # We set a RUNPATH pointing to foo and bar.
+  lib-check = stdenv.mkDerivation {
+    name = "lib-check-patchelfed";
+
+    buildInputs = [
+      foo
+      bar
+    ];
+
+    # Enable relative RPATHs in the patchelf setup hook!
+    patchelfRelativeRpaths = true;
+
+    dontUnpack = true;
+
+    installPhase = ''
+      # Compile binary with absolute RUNPATH pointing to the store locations of foo and bar
+      $CC -lfoo -lbar -Wl,-rpath,${lib.getLib foo}/lib -Wl,-rpath,${lib.getLib bar}/lib -o lib-check ${../auto-patchelf-hook-preserve-origin/lib-main.c}
+
+      mkdir -p $out/bin $out/libexec
+      cp lib-check $out/libexec/lib-check
+      ln -s ../libexec/lib-check $out/bin/lib-check
+    '';
+  };
+in
+stdenv.mkDerivation {
+  name = "patchelf-relative-rpaths-test";
+
+  nativeBuildInputs = [
+    patchelf
+  ];
+
+  buildCommand = ''
+    symlink="${lib-check}/bin/lib-check"
+    real_binary="${lib-check}/libexec/lib-check"
+
+    # Ensure the symlink executes successfully (verifies glibc resolves $ORIGIN relative to the real binary)
+    $symlink
+
+    # Print the rpath of the real binary to verify it contains $ORIGIN-based relative paths instead of absolute store paths
+    runpath=$(patchelf --print-rpath "$real_binary")
+    echo "Runpath is: $runpath"
+
+    # Verify that runpath contains $ORIGIN/../../ and does not contain absolute nix store paths of foo/bar
+    if [[ "$runpath" != *'$ORIGIN/../../'* ]]; then
+      echo "Error: Runpath does not contain relative $ORIGIN entry" >&2
+      exit 1
+    fi
+
+    if [[ "$runpath" == *"${foo}"* || "$runpath" == *"${bar}"* ]]; then
+      echo "Error: Runpath contains absolute store path of dependencies" >&2
+      exit 1
+    fi
+
+    touch $out
+  '';
+
+  meta.platforms = lib.platforms.all;
+  passthru = {
+    inherit lib-check;
+  };
+}
