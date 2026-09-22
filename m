From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] darwin.graphics_cmds: split out of swiftPackages.swift-build
Date: Tue, 22 Sep 2026 02:26:16 +0000
Message-ID: <565702.patch.83c0c9ef3995@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/83c0c9ef3995ee388b1962ecf2e4581dab6b4245
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sw/swift-build/extra-bins/copypng | 64 ---------------
 .../sw/swift-build/extra-bins/tiffutil        | 77 -------------------
 .../swift/by-name/sw/swift-build/package.nix  | 14 +---
 .../gr/graphics_cmds/extra-bins/copypng       | 64 +++++++++++++++
 .../gr/graphics_cmds/extra-bins/tiffutil      | 77 +++++++++++++++++++
 .../by-name/gr/graphics_cmds/package.nix      | 27 +++++++
 6 files changed, 169 insertions(+), 154 deletions(-)
 delete mode 100755 pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/copypng
 delete mode 100755 pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/tiffutil
 create mode 100755 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng
 create mode 100755 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/copypng b/pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/copypng
deleted file mode 100755
index 634c339ef173..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/copypng
+++ /dev/null
@@ -1,64 +0,0 @@
-#!/usr/bin/env bash
-
-set -eu -o pipefail
-
-compress=false
-optimize=""
-
-declare -a files=()
-
-echo "All args: $@"
-
-for arg in "${@}"; do
-  echo "Got arg: $arg"
-  test -n "$arg" && continue # Sometimes xcbuild passes empty arguments
-  case "$arg" in
-    -strip-PNG-text)
-      echo "Removing text chunks"
-      optimize="--strip tEXt,iTXt,zTXt"
-      ;;
-    -skip-PNGs)
-      echo "Not actually compressing"
-      compress=false
-      ;;
-    -compress)
-      echo "Actually in fact compressing"
-      compress=true
-      ;;
-    -*)
-      echo "warning: unrecognized option $1." >&2
-      ;;
-    *)
-      echo "Adding $1 to files"
-      files+=("$(realpath "$1")")
-      ;;
-  esac
-done
-
-echo "Got: ${files[@]} with length ${#files[@]}"
-
-case "${#files[@]}" in
-  0)
-    echo "error: missing source and destination files" >&2
-    exit 1
-    ;;
-  1)
-    echo "error: missing destination files" >&2
-    exit 1
-    ;;
-  2)
-    source=${files[0]}
-    dest=${files[1]}
-    ;;
-  *)
-    echo "warning: ignoring extra files passed to \`copypng\`"
-    source=${files[0]}
-    dest=${files[1]}
-    ;;
-esac
-
-if $compress; then
-  oxipng $optimize "$source" --force --out "$dest"
-else
-  @coreutils@/bin/cp "$source" "$dest"
-fi
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/tiffutil b/pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/tiffutil
deleted file mode 100755
index b987913d59f1..000000000000
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/extra-bins/tiffutil
+++ /dev/null
@@ -1,77 +0,0 @@
-#!/usr/bin/env bash
-
-set -eux -o pipefail
-
-compression=""
-cmd=copy
-outfile=""
-
-declare -a files=()
-
-while [ "$#" -gt 0 ]; do
-  test -z "$1" && continue # Sometimes xcbuild passes empty arguments
-  case "$1" in
-    -none)
-      compression=""
-      ;;
-    -lzw)
-      compression="-c lzw"
-      ;;
-    -packbits)
-      compression="-c packbits"
-      ;;
-    -cat)
-      cmd=cat
-      ;;
-    -catnosizecheck)
-      echo "warning: size checks are not implemented" >&2
-      cmd=cat
-      ;;
-    -cathidpicheck)
-      echo "warning: DPI guidelines checks are not implemented" >&2
-      cmd=cat
-      ;;
-    -extract)
-      shift
-      index=$1
-      shift
-      file=$(realpath "$1")
-      files+=("$file,$index")
-      ;;
-    -info|-verboseinfo|-dump)
-      cmd=info
-      ;;
-    -out)
-      shift
-      outfile=$(realpath "$1")
-      ;;
-    *)
-      files+=("$(realpath "$1")")
-      ;;
-  esac
-  shift
-done
-
-echo "Files: ${files[@]}"
-case "${#files[@]},$cmd" in
-  0,*)
-    echo "error: missing source and destination files" >&2
-    exit 1
-    ;;
-  1,*)
-    echo "Got one file, yay"
-    ;;
-  *,copy|*,info)
-    echo "error: too many input files specified"
-    exit 1
-    ;;
-esac
-
-case $cmd in
-  cat|copy)
-    tiffcp $compression "${files[@]}" "$outfile"
-    ;;
-  info)
-    tiffinfo "${files[@]}"
-    ;;
-esac
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
index e13b8b65de2f..5138db933155 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
@@ -28,18 +28,6 @@
 }:
 
 let
-  graphics_cmds = stdenvNoCC.mkDerivation {
-    pname = "graphics_cmds";
-    version = "1";
-
-    # Note: These depend on oxipng and tools from libtiff, but we don’t want to pull them into the Swift Build
-    # closure unnecessarily. Packages using those commands will have to add them themselves.
-    buildCommand = ''
-      install -m755 -D ${replaceVars ./extra-bins/copypng { inherit coreutils; }} "$out/bin/copypng"
-      install -m755 -D ${replaceVars ./extra-bins/tiffutil { }} "$out/bin/tiffutil"
-    '';
-  };
-
   swiftPlatform = stdenv.hostPlatform.swift.platform;
 in
 
@@ -65,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Remove as many impure paths as possible.
     (replaceVars ./patches/0001-replace-impure-paths.patch {
       xcrun = if stdenv.hostPlatform.isDarwin then xcbuild.xcrun else "/not-supported";
-      inherit graphics_cmds;
+      inherit (darwin) graphics_cmds;
       coreutils = lib.getBin coreutils;
       diffutils = lib.getBin diffutils;
       gnused = lib.getBin gnused;
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng
new file mode 100755
index 000000000000..e62fa08a4642
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng
@@ -0,0 +1,64 @@
+#!/usr/bin/env bash
+
+set -eu -o pipefail
+
+compress=false
+optimize=""
+
+declare -a files=()
+
+echo "All args: $@"
+
+for arg in "${@}"; do
+  echo "Got arg: $arg"
+  test -n "$arg" && continue # Sometimes xcbuild passes empty arguments
+  case "$arg" in
+    -strip-PNG-text)
+      echo "Removing text chunks"
+      optimize="--strip tEXt,iTXt,zTXt"
+      ;;
+    -skip-PNGs)
+      echo "Not actually compressing"
+      compress=false
+      ;;
+    -compress)
+      echo "Actually in fact compressing"
+      compress=true
+      ;;
+    -*)
+      echo "warning: unrecognized option $1." >&2
+      ;;
+    *)
+      echo "Adding $1 to files"
+      files+=("$(realpath "$1")")
+      ;;
+  esac
+done
+
+echo "Got: ${files[@]} with length ${#files[@]}"
+
+case "${#files[@]}" in
+  0)
+    echo "error: missing source and destination files" >&2
+    exit 1
+    ;;
+  1)
+    echo "error: missing destination files" >&2
+    exit 1
+    ;;
+  2)
+    source=${files[0]}
+    dest=${files[1]}
+    ;;
+  *)
+    echo "warning: ignoring extra files passed to \`copypng\`"
+    source=${files[0]}
+    dest=${files[1]}
+    ;;
+esac
+
+if $compress; then
+  @oxipng@/bin/oxipng $optimize "$source" --force --out "$dest"
+else
+  @coreutils@/bin/cp "$source" "$dest"
+fi
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
new file mode 100755
index 000000000000..86bdb10641db
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
@@ -0,0 +1,77 @@
+#!/usr/bin/env bash
+
+set -eux -o pipefail
+
+compression=""
+cmd=copy
+outfile=""
+
+declare -a files=()
+
+while [ "$#" -gt 0 ]; do
+  test -z "$1" && continue # Sometimes xcbuild passes empty arguments
+  case "$1" in
+    -none)
+      compression=""
+      ;;
+    -lzw)
+      compression="-c lzw"
+      ;;
+    -packbits)
+      compression="-c packbits"
+      ;;
+    -cat)
+      cmd=cat
+      ;;
+    -catnosizecheck)
+      echo "warning: size checks are not implemented" >&2
+      cmd=cat
+      ;;
+    -cathidpicheck)
+      echo "warning: DPI guidelines checks are not implemented" >&2
+      cmd=cat
+      ;;
+    -extract)
+      shift
+      index=$1
+      shift
+      file=$(realpath "$1")
+      files+=("$file,$index")
+      ;;
+    -info|-verboseinfo|-dump)
+      cmd=info
+      ;;
+    -out)
+      shift
+      outfile=$(realpath "$1")
+      ;;
+    *)
+      files+=("$(realpath "$1")")
+      ;;
+  esac
+  shift
+done
+
+echo "Files: ${files[@]}"
+case "${#files[@]},$cmd" in
+  0,*)
+    echo "error: missing source and destination files" >&2
+    exit 1
+    ;;
+  1,*)
+    echo "Got one file, yay"
+    ;;
+  *,copy|*,info)
+    echo "error: too many input files specified"
+    exit 1
+    ;;
+esac
+
+case $cmd in
+  cat|copy)
+    @libtiff@/bin/tiffcp $compression "${files[@]}" "$outfile"
+    ;;
+  info)
+    @libtiff@/bin/tiffinfo "${files[@]}"
+    ;;
+esac
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
new file mode 100644
index 000000000000..40423cdf0e08
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  coreutils,
+  libtiff,
+  oxipng,
+  replaceVars,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "graphics_cmds";
+  version = "1";
+
+  buildCommand = ''
+    install -m755 -D ${
+      replaceVars ./extra-bins/copypng { inherit coreutils oxipng; }
+    } "$out/bin/copypng"
+    install -m755 -D ${replaceVars ./extra-bins/tiffutil { inherit libtiff; }} "$out/bin/tiffutil"
+  '';
+
+  meta = {
+    description = "Mostly compatible replacements for copypng and tiffutil";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+    teams = [ lib.teams.darwin ];
+  };
+}
