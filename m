From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] auto-patchelf: add --relative-rpaths flag and hook option
Date: Mon, 22 Jun 2026 18:36:16 +0000
Message-ID: <534339.patch.5ec860a91cc3@nixpkgs.nixlore.dev>
In-Reply-To: <534339@nixpkgs.nixlore.dev>
References: <534339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534339/commits/5ec860a91cc3fade5dcffbbf8446934fa37a6d4a
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce `--relative-rpaths` to the `auto-patchelf` python script and expose it via the `autoPatchelfRelativeRpaths` environment variable in the `autoPatchelfHook` setup hook.

When enabled, absolute Nix store paths in the final RPATH are translated to relative paths starting with `$ORIGIN/`. Paths outside of the discovered Nix store (such as `/run/opengl-driver/lib` or other system paths) are preserved as absolute paths to prevent regressions.

Motivation:
This is an important step towards enabling fully relocatable binaries in Nix.
- Blog post: https://fzakaria.com/2026/06/21/nix-needs-relocatable-binaries
- Kernel discussion: https://lore.kernel.org/linux-mm/20260622043934.179879-1-farid.m.zakaria@gmail.com/T/#m794063929f1d44cf95f1ddc76dd86dc2a36f9ffb

Validation:
Added an integration test `tests.auto-patchelf-hook-relative-rpaths`. Building the test package’s intermediate binary:

  $ nix-build -A tests.auto-patchelf-hook-relative-rpaths.lib-check-autopatchelfed
  $ patchelf --print-rpath result/bin/lib-check
  $ORIGIN/../../i41qls6r4h8liynp69s848rcv7m59zlq-foo-test/lib:$ORIGIN/../../rkbip9jaw6piq9lasd531xg1l37yr8zz-bar-test-dev/lib

Assisted-by: Antigravity:Gemini-Pro
---
 .../au/auto-patchelf/source/auto-patchelf.py  | 42 ++++++++-
 .../au/autoPatchelfHook/auto-patchelf.sh      |  4 +
 .../default.nix                               | 90 +++++++++++++++++++
 pkgs/test/default.nix                         |  2 +
 4 files changed, 136 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/test/auto-patchelf-hook-relative-rpaths/default.nix

diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
index 33813168f560..a126f84c80ae 100644
--- a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
+++ b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
@@ -310,7 +310,7 @@ class Logger:
 
 
 
-def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], append_rpaths: list[Path] = [], keep_libc: bool = False, preserve_origin: bool = False, extra_args: list[str] = []) -> list[Dependency]:
+def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], append_rpaths: list[Path] = [], keep_libc: bool = False, preserve_origin: bool = False, relative_rpaths: bool = False, extra_args: list[str] = []) -> list[Dependency]:
     try:
         with open_elf(path) as elf:
 
@@ -425,6 +425,36 @@ def auto_patchelf_file(logger: Logger, path: Path, runtime_deps: list[Path], app
             if "$ORIGIN" in existing_rpath:
                 rpath.append(Path(existing_rpath))
 
+    if relative_rpaths:
+        # Determine the store directory to identify which absolute paths can be made relative.
+        # Check NIX_STORE environment variable first, then fall back dynamically to libc_lib's grandparent
+        # (which is guaranteed to point to the store when main() is running successfully).
+        store_dir_env = os.environ.get('NIX_STORE')
+        store_path = Path(store_dir_env) if store_dir_env else libc_lib.parent.parent
+        if store_path == Path('/'):
+            store_path = None
+
+        relative_rpath = []
+        for r in rpath:
+            if not r.is_absolute():
+                relative_rpath.append(r)
+            else:
+                in_store = True
+                if store_path:
+                    try:
+                        path.relative_to(store_path)
+                        r.relative_to(store_path)
+                    except ValueError:
+                        in_store = False
+
+                if in_store:
+                    # Construct relative path starting with $ORIGIN
+                    rel = os.path.relpath(r, path.parent)
+                    relative_rpath.append(Path(f"$ORIGIN/{rel}"))
+                else:
+                    relative_rpath.append(r)
+        rpath = relative_rpath
+
     # Dedup the rpath
     rpath_str = ":".join(dict.fromkeys(map(Path.as_posix, rpath)))
 
@@ -447,6 +477,7 @@ def auto_patchelf(
         append_rpaths: list[Path] = [],
         keep_libc: bool = False,
         preserve_origin: bool = False,
+        relative_rpaths: bool = False,
         add_existing: bool = True,
         extra_args: list[str] = []) -> None:
 
@@ -463,7 +494,7 @@ def auto_patchelf(
     dependencies = []
     for path in chain.from_iterable(glob(p, '*', recursive) for p in paths_to_patch):
         if not path.is_symlink() and path.is_file():
-            dependencies += auto_patchelf_file(logger, path, runtime_deps, append_rpaths, keep_libc, preserve_origin, extra_args)
+            dependencies += auto_patchelf_file(logger, path, runtime_deps, append_rpaths, keep_libc, preserve_origin, relative_rpaths, extra_args)
 
     missing = [dep for dep in dependencies if not dep.found]
 
@@ -549,6 +580,12 @@ def main() -> None:
         action="store_true",
         help="When possible, replace absolute RPATH entries with original $ORIGIN entries that resolve to the same directory.",
     )
+    parser.add_argument(
+        "--relative-rpaths",
+        dest="relative_rpaths",
+        action="store_true",
+        help="When possible, replace absolute RPATH entries with relative paths starting with $ORIGIN.",
+    )
     parser.add_argument(
         "--ignore-existing",
         dest="add_existing",
@@ -586,6 +623,7 @@ def main() -> None:
         append_rpaths=args.append_rpaths,
         keep_libc=args.keep_libc,
         preserve_origin=args.preserve_origin,
+        relative_rpaths=args.relative_rpaths,
         add_existing=args.add_existing,
         extra_args=args.extra_args)
 
diff --git a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
index 9f195ceead82..2685f1520fdf 100644
--- a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
+++ b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
@@ -59,6 +59,10 @@ autoPatchelf() {
     concatTo patchelfFlagsArray patchelfFlags
     concatTo autoPatchelfFlagsArray autoPatchelfFlags
 
+    if [[ -n "${autoPatchelfRelativeRpaths-}" ]]; then
+        autoPatchelfFlagsArray+=("--relative-rpaths")
+    fi
+
     # Check if ignoreMissingDepsArray contains "1" and if so, replace it with
     # "*", printing a deprecation warning.
     for dep in "${ignoreMissingDepsArray[@]}"; do
diff --git a/pkgs/test/auto-patchelf-hook-relative-rpaths/default.nix b/pkgs/test/auto-patchelf-hook-relative-rpaths/default.nix
new file mode 100644
index 000000000000..08f58d853dfa
--- /dev/null
+++ b/pkgs/test/auto-patchelf-hook-relative-rpaths/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  tests,
+  autoPatchelfHook,
+  patchelf,
+}:
+
+let
+  foo = tests.stdenv-inputs.foo;
+  bar = tests.stdenv-inputs.bar;
+
+  # We build a simple binary that links against foo and bar.
+  # But we don't set any rpath during compilation so that it needs to be patched.
+  lib-check = stdenv.mkDerivation {
+    name = "lib-check-unpatched";
+
+    buildInputs = [
+      foo
+      bar
+    ];
+
+    buildCommand = ''
+      $CC -lfoo -lbar -o lib-check ${../auto-patchelf-hook-preserve-origin/lib-main.c}
+      mkdir -p $out/bin
+      cp lib-check $out/bin/
+    '';
+  };
+
+  # Now we run autoPatchelfHook with autoPatchelfRelativeRpaths = true
+  lib-check-autopatchelfed = stdenv.mkDerivation {
+    name = "lib-check-autopatchelfed";
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+    ];
+
+    buildInputs = [
+      foo
+      bar
+    ];
+
+    autoPatchelfRelativeRpaths = true;
+
+    dontUnpack = true;
+
+    installPhase = ''
+      mkdir -p $out/bin $out/libexec
+      cp ${lib-check}/bin/lib-check $out/libexec/lib-check
+      ln -s ../libexec/lib-check $out/bin/lib-check
+    '';
+  };
+in
+stdenv.mkDerivation {
+  name = "auto-patchelf-hook-relative-rpaths";
+
+  nativeBuildInputs = [
+    patchelf
+  ];
+
+  buildCommand = ''
+    symlink="${lib-check-autopatchelfed}/bin/lib-check"
+    real_binary="${lib-check-autopatchelfed}/libexec/lib-check"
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
+    inherit lib-check lib-check-autopatchelfed;
+  };
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 63e8e2b32aae..f17a95cfe28e 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -244,6 +244,8 @@ in
 
   auto-patchelf-hook-preserve-origin = callPackage ./auto-patchelf-hook-preserve-origin { };
 
+  auto-patchelf-hook-relative-rpaths = callPackage ./auto-patchelf-hook-relative-rpaths { };
+
   # Accumulate all passthru.tests from arrayUtilities into a single attribute set.
   arrayUtilities = recurseIntoAttrs (
     concatMapAttrs (
