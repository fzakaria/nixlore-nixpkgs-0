From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-patchelf: add autoPatchelfIgnoreFiles to skip patching specific ELF files
Date: Mon, 26 Oct 2026 18:29:05 +0000
Message-ID: <579335.patch.ef630deed8ba@nixpkgs.nixlore.dev>
In-Reply-To: <579335@nixpkgs.nixlore.dev>
References: <579335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579335/commits/ef630deed8baf17ae053c892db665d6d10a9ecb7
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/autopatchelf.section.md             | 13 ++++++++++++
 .../au/auto-patchelf/source/auto-patchelf.py  | 21 +++++++++++++++++++
 .../au/autoPatchelfHook/auto-patchelf.sh      |  2 ++
 pkgs/test/auto-patchelf-hook/package.nix      | 10 +++++++++
 4 files changed, 46 insertions(+)

diff --git a/doc/hooks/autopatchelf.section.md b/doc/hooks/autopatchelf.section.md
index 9c652e8da683..e015629a202b 100644
--- a/doc/hooks/autopatchelf.section.md
+++ b/doc/hooks/autopatchelf.section.md
@@ -8,4 +8,17 @@ In certain situations you may want to run the main command (`autoPatchelf`) of t
 
 By default `autoPatchelf` will fail as soon as any ELF file requires a dependency which cannot be resolved via the given build inputs. In some situations you might prefer to just leave missing dependencies unpatched and continue to patch the rest. This can be achieved by setting the `autoPatchelfIgnoreMissingDeps` environment variable to a non-empty value. `autoPatchelfIgnoreMissingDeps` can be set to a list like `autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" "libcudart.so.1" ];` or to `[ "*" ]` to ignore all missing dependencies.
 
+To skip patching specific ELF files, set `autoPatchelfIgnoreFiles` to a list of shell-style glob patterns:
+
+```nix
+stdenv.mkDerivation {
+  pname = "example";
+  autoPatchelfIgnoreFiles = [ "lib/app/static-binary" ];
+}
+```
+
+Use this for statically-linked binaries whose relocation bootstrap is corrupted when `patchelf` rewrites their rpath.
+
+Each pattern matches the file path relative to the patched output root and the bare file name.
+
 The `autoPatchelf` command also recognizes a `--no-recurse` command line flag, which prevents it from recursing into subdirectories.
diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
index b16c98096360..2d7486151d7b 100644
--- a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
+++ b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
@@ -498,6 +498,7 @@ def auto_patchelf(
         runtime_deps: list[Path],
         recursive: bool = True,
         ignore_missing: list[str] = [],
+        ignore_files: list[str] = [],
         append_rpaths: list[Path] = [],
         keep_libc: bool = False,
         preserve_origin: bool = False,
@@ -519,6 +520,15 @@ def auto_patchelf(
     for containing_path in paths_to_patch:
         for path in glob(containing_path, '*', recursive):
             if not path.is_symlink() and path.is_file():
+                # Skip files explicitly excluded from patching.
+                try:
+                    rel = path.relative_to(containing_path)
+                except ValueError:
+                    rel = path
+                if any(fnmatch(rel.as_posix(), pat) or fnmatch(path.name, pat)
+                       for pat in ignore_files):
+                    logger.log(SkipFile(file=path, reason="it is explicitly excluded"))
+                    continue
                 dependencies += auto_patchelf_file(
                     logger=logger,
                     runtime_deps=runtime_deps,
@@ -564,6 +574,16 @@ def main() -> None:
         default=[],
         help="Do not fail when some dependencies are not found."
     )
+    parser.add_argument(
+        "--ignore-files",
+        nargs="*",
+        type=str,
+        default=[],
+        help="Shell-style glob patterns of files to skip patching. Patterns match "
+             "against the file path relative to the patched root, as well as the bare "
+             "file name. Useful for ELF files that must keep their original layout, "
+             "e.g. PyInstaller bootloaders that crash when patchelf rewrites them."
+    )
     parser.add_argument(
         "--no-recurse",
         dest="recursive",
@@ -655,6 +675,7 @@ def main() -> None:
         args.runtime_dependencies,
         args.recursive,
         args.ignore_missing,
+        ignore_files=args.ignore_files,
         append_rpaths=args.append_rpaths,
         keep_libc=args.keep_libc,
         preserve_origin=args.preserve_origin,
diff --git a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
index 9f195ceead82..e0671498c09c 100644
--- a/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
+++ b/pkgs/by-name/au/autoPatchelfHook/auto-patchelf.sh
@@ -54,6 +54,7 @@ autoPatchelf() {
     done
 
     concatTo ignoreMissingDepsArray autoPatchelfIgnoreMissingDeps
+    concatTo ignoreFilesArray autoPatchelfIgnoreFiles
     concatTo appendRunpathsArray appendRunpaths
     concatTo runtimeDependenciesArray runtimeDependencies
     concatTo patchelfFlagsArray patchelfFlags
@@ -74,6 +75,7 @@ autoPatchelf() {
     auto-patchelf                                                       \
         ${norecurse:+--no-recurse}                                      \
         --ignore-missing "${ignoreMissingDepsArray[@]}"                 \
+        --ignore-files "${ignoreFilesArray[@]}"                         \
         --paths "$@"                                                    \
         --libs "${autoPatchelfLibs[@]}"                                 \
                "${extraAutoPatchelfLibs[@]}"                            \
diff --git a/pkgs/test/auto-patchelf-hook/package.nix b/pkgs/test/auto-patchelf-hook/package.nix
index 79bab058fc1b..7d9fd438cd3c 100644
--- a/pkgs/test/auto-patchelf-hook/package.nix
+++ b/pkgs/test/auto-patchelf-hook/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mv usr $out
+    cp "$out/bin/ToneLib-Jam" "$out/bin/ToneLib-Jam-ignored"
   '';
 
   buildInputs = [
@@ -57,6 +58,10 @@ stdenv.mkDerivation {
     "libasound.so.2"
   ];
 
+  autoPatchelfIgnoreFiles = [
+    "bin/ToneLib-Jam-ignored"
+  ];
+
   inherit runtimeDependencies;
 
   # Additional phase performing the actual test.
@@ -68,7 +73,9 @@ stdenv.mkDerivation {
     in
     ''
       local binary="$out/bin/ToneLib-Jam"
+      local ignored="$out/bin/ToneLib-Jam-ignored"
       local interpreter=$(patchelf --print-interpreter $binary)
+      local ignoredInterpreter=$(patchelf --print-interpreter $ignored)
       local runpath=$(patchelf --print-rpath $binary)
       local glibcStorePath="${stdenv.cc.libc}"
 
@@ -78,6 +85,9 @@ stdenv.mkDerivation {
       echo "[auto-patchelf-hook-test]: Check that the interpreter is in the store"
       test "''${interpreter#$glibcStorePath}" != "$interpreter"
 
+      echo "[auto-patchelf-hook-test]: Check that the ignored binary is not patched"
+      test "''${ignoredInterpreter#$glibcStorePath}" = "$ignoredInterpreter"
+
       readarray -td':' runpathArray < <(echo -n "$runpath")
 
       echo "[auto-patchelf-hook-test]: Check that the runpath has the right number of entries"
