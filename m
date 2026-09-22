From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] darwin.graphics_cmds: bug fixes and improvements
Date: Tue, 22 Sep 2026 02:26:17 +0000
Message-ID: <565702.patch.297e02573170@nixpkgs.nixlore.dev>
In-Reply-To: <565702@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702/commits/297e02573170df485510c6bc40d6cd4dc1782f37
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add tests to confirm expected behavior based Apple’s utilities;
- Fix broken behavior in `copypng` and `tiffutil`.
---
 .../darwin/by-name/gr/graphics_cmds/Kyuafile  |   2 +
 .../gr/graphics_cmds/extra-bins/copypng       |  58 +-
 .../gr/graphics_cmds/extra-bins/tiffutil      | 322 ++++++++--
 .../by-name/gr/graphics_cmds/package.nix      |  69 +-
 .../by-name/gr/graphics_cmds/tests/Kyuafile   |   5 +
 .../by-name/gr/graphics_cmds/tests/copypng.sh | 151 +++++
 .../tests/data/expected-cat-file.tiff         | Bin 0 -> 10496 bytes
 .../tests/data/expected-compress-16-bit.png   | Bin 0 -> 337 bytes
 .../tests/data/expected-compress-8-bit.png    | Bin 0 -> 338 bytes
 ...xpected-compress-strip-png-text-16-bit.png | Bin 0 -> 146 bytes
 ...expected-compress-strip-png-text-8-bit.png | Bin 0 -> 146 bytes
 .../tests/data/expected-compression-lzw.tiff  | Bin 0 -> 4048 bytes
 .../tests/data/expected-compression-none.tiff | Bin 0 -> 19790 bytes
 .../data/expected-compression-packbits.tiff   | Bin 0 -> 15854 bytes
 .../tests/data/expected-extracted-file.tiff   | Bin 0 -> 814 bytes
 .../expected-hidpi-failed_requirements.tiff   | Bin 0 -> 12776 bytes
 .../tests/data/expected-hidpi-image.tiff      | Bin 0 -> 11654 bytes
 .../data/expected-hidpi-single-image.tiff     | Bin 0 -> 2898 bytes
 .../data/expected-hidpi-too-many-images.tiff  | Bin 0 -> 14130 bytes
 .../data/expected-multi-image-cat-file.tiff   | Bin 0 -> 13992 bytes
 ...ed-multi-image-different-dpi-cat-file.tiff | Bin 0 -> 4310 bytes
 ...d-multi-image-different-size-cat-file.tiff | Bin 0 -> 3742 bytes
 .../data/expected-multi-image-hidpi.tiff      | Bin 0 -> 5240 bytes
 .../data/expected-strip-png-text-16-bit.png   | Bin 0 -> 283 bytes
 .../data/expected-strip-png-text-8-bit.png    | Bin 0 -> 243 bytes
 .../tests/data/input-test-file-100dpi.tiff    | Bin 0 -> 1132 bytes
 .../tests/data/input-test-file-16-bit.png     | Bin 0 -> 474 bytes
 .../tests/data/input-test-file-4x4.tiff       | Bin 0 -> 368 bytes
 .../tests/data/input-test-file-8-bit.png      | Bin 0 -> 435 bytes
 .../tests/data/input-test-file.tiff           | Bin 0 -> 3508 bytes
 .../tests/data/input-test-file@2.tiff         | Bin 0 -> 1132 bytes
 .../tests/data/input-test-file@3.tiff         | Bin 0 -> 1914 bytes
 .../gr/graphics_cmds/tests/tiffutil.sh        | 598 ++++++++++++++++++
 33 files changed, 1116 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/Kyuafile
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/Kyuafile
 create mode 100755 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/copypng.sh
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-cat-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-16-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-8-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-strip-png-text-16-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-strip-png-text-8-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-lzw.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-none.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-packbits.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-extracted-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-failed_requirements.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-image.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-single-image.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-too-many-images.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-cat-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-different-dpi-cat-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-different-size-cat-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-hidpi.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-strip-png-text-16-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-strip-png-text-8-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-100dpi.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-16-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-4x4.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-8-bit.png
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file@2.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file@3.tiff
 create mode 100755 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/Kyuafile b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/Kyuafile
new file mode 100644
index 000000000000..7f07b06b9ff6
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/Kyuafile
@@ -0,0 +1,2 @@
+syntax(2)
+include("tests/Kyuafile")
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng
index e62fa08a4642..9e881c36172b 100755
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/copypng
@@ -2,48 +2,56 @@
 
 set -eu -o pipefail
 
-compress=false
-optimize=""
+declare skip=false
+
+declare -a compress=()
+declare -a optimize=()
 
 declare -a files=()
 
-echo "All args: $@"
+# The version of copypng shipped with Xcode creates iPhone-optimized PNGs by default. This implementation does not.
+# - It’s an undocumented extension. While some work has been done reverse-engineering it, support for writing it is not
+#   widespread. In particular, neither oxipng nor upstream pngcrush support writing it;
+# - It’s apparently considered deprecated. See: https://github.com/w3c/png/issues/45#issuecomment-3489696077; and
+# - It may not even be better for application performance. See: https://imageoptim.com/tweetbot.html.
 
-for arg in "${@}"; do
-  echo "Got arg: $arg"
-  test -n "$arg" && continue # Sometimes xcbuild passes empty arguments
+for arg in "$@"; do
   case "$arg" in
     -strip-PNG-text)
-      echo "Removing text chunks"
-      optimize="--strip tEXt,iTXt,zTXt"
+      optimize=('--strip' 'tEXt,iTXt,zTXt')
+      if [[ "${#compress[@]}" == 0 ]]; then
+          compress=('--nx' '--nz')
+      fi
       ;;
     -skip-PNGs)
-      echo "Not actually compressing"
-      compress=false
+      skip=true
       ;;
     -compress)
-      echo "Actually in fact compressing"
-      compress=true
+      compress=('-o' 'max')
+      ;;
+    "")
+      # Sometimes xcbuild passes empty arguments
       ;;
     -*)
-      echo "warning: unrecognized option $1." >&2
+      printf "%s" "WARNING: Ignoring unknown option $arg"
       ;;
     *)
-      echo "Adding $1 to files"
-      files+=("$(realpath "$1")")
+      files+=("$arg")
       ;;
   esac
 done
 
-echo "Got: ${files[@]} with length ${#files[@]}"
+if [[ "${#compress[@]}" == 0 ]]; then
+    skip=true
+fi
 
 case "${#files[@]}" in
   0)
-    echo "error: missing source and destination files" >&2
+    @echo@ "ERROR: Can't find"
     exit 1
     ;;
   1)
-    echo "error: missing destination files" >&2
+    @echo@ "ERROR: Destination file missing"
     exit 1
     ;;
   2)
@@ -51,14 +59,20 @@ case "${#files[@]}" in
     dest=${files[1]}
     ;;
   *)
-    echo "warning: ignoring extra files passed to \`copypng\`"
     source=${files[0]}
     dest=${files[1]}
     ;;
 esac
 
-if $compress; then
-  @oxipng@/bin/oxipng $optimize "$source" --force --out "$dest"
+# Apple’s `copypng` appears to ignore any flags and will only copy files with bit depths other than 8-bit.
+# This is included to be compatible, but maybe we should have a flag to optimize them anyway.
+if [[ "${XCODE_HIGH_BIT_DEPTH_COMPAT:-0}" == "1" && ! $(@file@ "$source") =~ 8-bit ]]; then
+    @echo@ 'libpng warning: Warning: Input PNG does not have an 8 bit input depth.  Please convert your PNG to 8-bit for optimal performance on iPhone OS.'
+    skip=true
+fi
+
+if $skip; then
+  @cp@ "$source" "$dest"
 else
-  @coreutils@/bin/cp "$source" "$dest"
+  @oxipng@ --quiet "${compress[@]}" "${optimize[@]}" "$source" --force --out "${dest[@]}"
 fi
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
index 86bdb10641db..13571be4ad33 100755
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
@@ -1,77 +1,277 @@
 #!/usr/bin/env bash
 
-set -eux -o pipefail
+set -eu -o pipefail
 
-compression=""
-cmd=copy
-outfile=""
+declare compression=()
+declare cmd=usage
+declare outfile=out.tiff
+
+declare -A options=(
+  [dump_images]=false
+  [hidpicheck]=false
+  [normalize_dpi]=false
+  [nosizecheck]=false
+  [index]=
+)
 
 declare -a files=()
 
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
+check_hidpi_image_set() {
+    local -a image_props
+    readarray -d\  -t image_props <<< "$1"
+
+    # The Aqua requirement appears to be two images with the same point size where the DPI of the second
+    # is twice the DPI of the first.
+    if [ "${#image_props[@]}" != 2 ]; then
+        return 1
+    fi
+
+    local image_pts=""
+    local image_dpi_x=""
+    local image_dpi_y=""
+
+    for prop in "${image_props[@]}"; do
+        local pts=$(@cut@ -d\| -f1 <<< $prop)
+        if [[ -n "$image_pts" && "$pts" != "$image_pts" ]]; then
+            return 1
+        else
+            image_pts=$pts
+        fi
+
+        local dpi=$(@cut@ -d\| -f2 <<< $prop)
+        local dpi_x=$(@cut@ -dx -f1 <<< $dpi)
+        local dpi_y=$(@cut@ -dx -f2 <<< $dpi)
+
+        # The order of images doesn’t matter. Both just need to meet the requirements.
+        if [ -z "$image_dpi_x" ]; then
+            image_dpi_x=$dpi_x
+            image_dpi_y=$dpi_y
+        elif
+            [[
+                ( $((dpi_x * 2)) -ne "$image_dpi_x" || $((dpi_y * 2)) -ne "$image_dpi_y")
+                && ( $((image_dpi_x * 2)) -ne "$dpi_x" || $((image_dpi_y * 2)) -ne "$dpi_y")
+            ]]; then
+            return 1
+        fi
+    done
+}
+
+get_dimensions() {
+    local src=$1
+    local out=$(@tiffinfo@ "$src")
+    @tiffinfo@ "$src" | @sed@ -nE -e 's/^ *Image Width: ([0-9]+) Image Length: ([0-9]+)$/\1x\2/p'
+}
+
+get_resolutions() {
+    local src=$1
+    local out=$(@tiffinfo@ "$src")
+    @tiffinfo@ "$src" | @sed@ -nE -e 's/^ *Resolution: ([0-9]+), ([0-9]+).*$/\1x\2/p'
+}
+
+usage() {
+    @echo@ "tiffutil: <command> <input> [<input>...] [-out <output>]"
+    @echo@
+    @echo@ "Arguments:"
+    @echo@ "  <input>               One or more files to provide to command. Some commands"
+    @echo@ "                        may support only one file. The effect of the command"
+    @echo@ "                        will be applied to every image in the input files."
+    @echo@ "  <output>              Where to write the output of the command."
+    @echo@ "                        Default: “out.tiff” in the current working directory."
+    @echo@
+    @echo@ "Compression Commands:"
+    @echo@ "Copy all images from <input> to <output> and compress it with the specified"
+    @echo@ "algorithm. Only one <input> is supported."
+    @echo@ "  -none                 Write <output> with no compression."
+    @echo@ "  -lzw                  Write <output> using LZW compression."
+    @echo@ "  -packbits             Write <output> using PackBits compression."
+    @echo@
+    @echo@ "Concatenation Commands:"
+    @echo@ "Combine all images from one or more <input> and write them to <output>."
+    @echo@ "  -cat                  Copy all images in <input> to <output>."
+    @echo@ "  -catnosizecheck       Like “-cat” except suppress warnings about size."
+    @echo@ "  -cathidpicheck        Like “-cat” except warn when images do not conform to"
+    @echo@ "                        Aqua requirements. Normalizes DPI of images to 72x72."
+    @echo@
+    @echo@ "Extraction Commands:"
+    @echo@ "Extracts image from <input> to <output>"
+    @echo@ "  -extract <index>      Extract image at directory <index> from <input>."
+    @echo@
+    @echo@ "Informational Commands:"
+    @echo@ "Support only one <input> and no <output>."
+    @echo@ "  -info                 Prints information about <input>."
+    @echo@ "  -verboseinfo          A more verbose way of specifying “-info”."
+    @echo@ "  -dump                 Equivalent to \`tiffdump\`."
+    exit 1
+}
+
+# Parse the command.
+case "${1-}" in
+    "")
+        usage
+        ;;
+    -none|-lzw|-packbits)
+        compression=('-c' "${1:1}")
+        cmd=copy
+        ;;
+    -catnosizecheck|-cathidpicheck)
+        options["${1:4}"]=true
+        ;&
     -cat)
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
+        cmd=cat
+        ;;
+    -dump)
+        cmd=dump
+        ;;
     -extract)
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
+        cmd=extract
+        shift
+        options[index]=$1
+        ;;
+    -info|-verboseinfo)
+        cmd=info
+        ;;
+esac
+shift
+
+# Treat remaining args as files until we hit “-out”.
+while [[ "$#" -gt 0 && "$1" != "-out" ]]; do
+  if [ -n "$1" ]; then
+      files+=("$1")
+  fi
   shift
 done
 
-echo "Files: ${files[@]}"
+# Get the output file (default: out.tiff).
+case $cmd,"${1-}","${2-}" in
+    *,-out,)
+        # If a filename isn’t specified, treat `-out` as a file name.
+        files+=('-out')
+        ;;
+    dump,-out,*|info,-out,*)
+        @echo@ "Error: Can't specify output file name for -info, -verboseinfo, or -dump."
+        usage
+        ;;
+    *,-out,*)
+        outfile=$2
+        ;;
+esac
+
 case "${#files[@]},$cmd" in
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
+    0,*)
+        usage
+        ;;
+    1,*)
+        ;;
+    *,copy|*,extract)
+        @echo@ "Error: One input file name expected."
+        usage
+        ;;
 esac
 
 case $cmd in
-  cat|copy)
-    @libtiff@/bin/tiffcp $compression "${files[@]}" "$outfile"
-    ;;
-  info)
-    @libtiff@/bin/tiffinfo "${files[@]}"
-    ;;
+   cat|copy)
+      declare num_images=0
+      declare -A plurals=([1]="")
+
+      declare -A sizes_seen=()
+      declare -a tiff_infos=()
+
+      for tiff in "${files[@]}"; do
+          declare -a dims
+          readarray -t dims <<< $(get_dimensions "$tiff")
+
+          declare -a dpis
+          readarray -t dpis <<< $(get_resolutions "$tiff")
+
+          for idx in "${!dims[@]}"; do
+              dim=${dims[$idx]}
+              dim_x=$(@cut@ -dx -f1 <<< $dim)
+              dim_y=$(@cut@ -dx -f2 <<< $dim)
+
+              dpi=${dpis[$idx]}
+              dpi_x=$(@cut@ -dx -f1 <<< $dpi)
+              dpi_y=$(@cut@ -dx -f2 <<< $dpi)
+
+              pts_x=$((dim_x * 7200 / dpi_x))
+              pts_y=$((dim_y * 7200 / dpi_y))
+              if [[ "${pts_x: -2}" = "00" && "${pts_x: -2}" = "00" ]]; then
+                  pts="${pts_x: 0:-2}x${pts_y: 0:-2}"
+              else
+                  pts="${pts_x: 0:-2}.${pts_x: -2}x${pts_y: 0:-2}.${pts_y: -2}"
+              fi
+
+              sizes_seen[$pts]="${sizes_seen[$pts]+${sizes_seen[$pts]-} }$pts|$dpi"
+              num_images=$((num_images + 1))
+
+              tiff_infos+=("Image $((idx + 1)) in file $tiff: $pts points ($dim pixels, $dpi dpi)")
+          done
+      done
+
+      if ${options[hidpicheck]}; then
+          if ! check_hidpi_image_set "${sizes_seen[*]}"; then
+              @echo@ "Warning: Sizes of concatenated images do not follow Aqua guidelines for resolution independent multi-image TIFFs."
+              @echo@ "         Please provide two images, one with exactly twice the pixel width as the other."
+              options[dump_images]=true
+          fi
+          options[normalize_dpi]=true
+      elif ! ${options[nosizecheck]} && [ "${#sizes_seen[@]}" -gt 1 ]; then
+          @echo@ 'Warning: Sizes of concatenated images are not the same; this will lead to problems in choosing the appropriate image in some cases.'
+          options[dump_images]=true
+      fi
+
+      if ${options[dump_images]}; then
+          for info in "${tiff_infos[@]}"; do
+              @echo@ " $info"
+          done
+      fi
+
+      @echo@ "$num_images image${plurals[$num_images]-s} written to $outfile."
+
+      if [[ "$cmd" = "cat" && "${#files[@]}" -eq 1 ]]; then
+          @cp@ -- "${files[@]}" "$outfile"
+      else
+          @tiffcp@ "${compression[@]}" -- "${files[@]}" "$outfile"
+      fi
+
+      if ${options[normalize_dpi]}; then
+          for idx in $(seq 0 $((num_images - 1))); do
+              # 282 and 283 are the tag numbers for XResolution and YResolution respectively.
+              @tiffset@ -d $idx -s 282 72.0 -- "$outfile"
+              @tiffset@ -d $idx -s 283 72.0 -- "$outfile"
+          done
+      fi
+      ;;
+   dump)
+      for file in "${files[@]}"; do
+          if ${print_newline-false}; then
+              @echo@
+              @echo@ "*** $file"
+          elif [ "${#files[@]}" -gt 1 ]; then
+              print_newline=true
+              @echo@ "*** $file"
+          fi
+          @tiffdump@ -- "$file" \
+              | @tail@ -n +2
+      done
+      ;;
+   extract)
+      @tiffcp@ "${compression[@]}" -- "${files[@]}","${options[index]}" "$outfile"
+      @echo@ "1 image written to $outfile."
+      ;;
+   usage)
+      usage
+      ;;
+   info)
+      for file in "${files[@]}"; do
+          if ${print_newline-false}; then
+              @echo@
+              @echo@ "*** $file"
+          elif [ "${#files[@]}" -gt 1 ]; then
+              print_newline=true
+              @echo@ "*** $file"
+          fi
+          @tiffinfo@ -- "$file" \
+              | @sed@ -E -e '/^=== TIFF directory/d;/^$/d;s/^TIFF (Directory at) offset (0x[0-9a-fA-F]*) .*$/\1 \2/'
+      done
+      ;;
 esac
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
index 40423cdf0e08..49ad191be1ae 100644
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
@@ -1,9 +1,13 @@
 {
   lib,
+  atf,
+  bashNonInteractive,
   coreutils,
+  file,
+  gnused,
+  kyua,
   libtiff,
   oxipng,
-  replaceVars,
   stdenvNoCC,
 }:
 
@@ -11,13 +15,66 @@ stdenvNoCC.mkDerivation {
   pname = "graphics_cmds";
   version = "1";
 
-  buildCommand = ''
-    install -m755 -D ${
-      replaceVars ./extra-bins/copypng { inherit coreutils oxipng; }
-    } "$out/bin/copypng"
-    install -m755 -D ${replaceVars ./extra-bins/tiffutil { inherit libtiff; }} "$out/bin/tiffutil"
+  src = ./.;
+
+  dontConfigure = true;
+
+  strictDeps = true;
+
+  buildInputs = [ bashNonInteractive ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir build
+
+    substitute extra-bins/copypng build/copypng \
+      --replace-fail '@cp@' ${lib.getExe' coreutils "cp"} \
+      --replace-fail '@echo@' ${lib.getExe' coreutils "echo"} \
+      --replace-fail '@file@' ${lib.getExe file} \
+      --replace-fail '@oxipng@' ${lib.getExe oxipng}
+
+    substitute extra-bins/tiffutil build/tiffutil \
+      --replace-fail '@cp@' ${lib.getExe' coreutils "cp"} \
+      --replace-fail '@cut@' ${lib.getExe' coreutils "cut"} \
+      --replace-fail '@echo@' ${lib.getExe' coreutils "echo"} \
+      --replace-fail '@tail@' ${lib.getExe' coreutils "tail"} \
+      --replace-fail '@sed@' ${lib.getExe gnused} \
+      --replace-fail '@tiffcp@' ${lib.getExe' libtiff "tiffcp"} \
+      --replace-fail '@tiffdump@' ${lib.getExe' libtiff "tiffdump"} \
+      --replace-fail '@tiffinfo@' ${lib.getExe' libtiff "tiffinfo"} \
+      --replace-fail '@tiffset@' ${lib.getExe' libtiff "tiffset"}
+
+    chmod a+x build/*
+
+    patchShebangs --host build
+
+    runHook postBuild
   '';
 
+  doCheck = stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform;
+
+  nativeCheckInputs = [
+    atf
+    kyua
+  ];
+
+  preCheck = ''
+    export PATH=$PWD/build:$PATH
+    patchShebangs tests
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m755 -D build/copypng "$out/bin/copypng"
+    install -m755 -D build/tiffutil "$out/bin/tiffutil"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Mostly compatible replacements for copypng and tiffutil";
     platforms = lib.platforms.unix;
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/Kyuafile b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/Kyuafile
new file mode 100644
index 000000000000..4865e989fb09
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/Kyuafile
@@ -0,0 +1,5 @@
+syntax(2)
+
+test_suite("graphics_cmds")
+atf_test_program{name="copypng.sh"}
+atf_test_program{name="tiffutil.sh"}
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/copypng.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/copypng.sh
new file mode 100755
index 000000000000..1c70fddd4673
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/copypng.sh
@@ -0,0 +1,151 @@
+#!/usr/bin/env atf-sh
+
+atf_test_case compress_leaves_chunks_alone_8_bit
+compress_leaves_chunks_alone_8_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compress-8-bit.png" \
+        copypng -compress "$(atf_get_srcdir)/data/input-test-file-8-bit.png" /dev/stdout
+}
+
+atf_test_case compress_works_with_strip_png_text_8_bit
+compress_works_with_strip_png_text_8_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compress-strip-png-text-8-bit.png" \
+        copypng -compress -strip-PNG-text "$(atf_get_srcdir)/data/input-test-file-8-bit.png" /dev/stdout
+}
+
+atf_test_case skips_png_copies_the_file_8_bit
+skips_png_copies_the_file_8_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-8-bit.png" \
+        copypng -skip-PNGs "$(atf_get_srcdir)/data/input-test-file-8-bit.png" /dev/stdout
+}
+
+atf_test_case skips_png_ignores_text_removal_option_8_bit
+skips_png_ignores_text_removal_option_8_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-8-bit.png" \
+        copypng -skip-PNGs -strip-PNG-text "$(atf_get_srcdir)/data/input-test-file-8-bit.png" /dev/stdout
+}
+
+atf_test_case skips_png_ignores_compress_8_bit
+skips_png_ignores_compress_8_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-8-bit.png" \
+        copypng -skip-PNGs -compress "$(atf_get_srcdir)/data/input-test-file-8-bit.png" /dev/stdout
+}
+
+atf_test_case specifying_no_options_just_copies_8_bit
+specifying_no_options_just_copies_8_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-8-bit.png" \
+        copypng "$(atf_get_srcdir)/data/input-test-file-8-bit.png" /dev/stdout
+}
+
+atf_test_case strip_png_text_removes_tEXt_iTXt_zTXt_chunks_8_bit
+strip_png_text_removes_tEXt_iTXt_zTXt_chunks_8_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-strip-png-text-8-bit.png" \
+        copypng -strip-PNG-text "$(atf_get_srcdir)/data/input-test-file-8-bit.png" /dev/stdout
+}
+
+atf_test_case compress_leaves_chunks_alone_16_bit
+compress_leaves_chunks_alone_16_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compress-16-bit.png" \
+        copypng -compress "$(atf_get_srcdir)/data/input-test-file-16-bit.png" /dev/stdout
+}
+
+atf_test_case compress_works_with_strip_png_text_16_bit
+compress_works_with_strip_png_text_16_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compress-strip-png-text-16-bit.png" \
+        copypng -compress -strip-PNG-text "$(atf_get_srcdir)/data/input-test-file-16-bit.png" /dev/stdout
+}
+
+atf_test_case skips_png_copies_the_file_16_bit
+skips_png_copies_the_file_16_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-16-bit.png" \
+        copypng -skip-PNGs "$(atf_get_srcdir)/data/input-test-file-16-bit.png" /dev/stdout
+}
+
+atf_test_case skips_png_ignores_text_removal_option_16_bit
+skips_png_ignores_text_removal_option_16_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-16-bit.png" \
+        copypng -skip-PNGs -strip-PNG-text "$(atf_get_srcdir)/data/input-test-file-16-bit.png" /dev/stdout
+}
+
+atf_test_case skips_png_ignores_compress_16_bit
+skips_png_ignores_compress_16_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-16-bit.png" \
+        copypng -skip-PNGs -compress "$(atf_get_srcdir)/data/input-test-file-16-bit.png" /dev/stdout
+}
+
+atf_test_case specifying_no_options_just_copies_16_bit
+specifying_no_options_just_copies_16_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-16-bit.png" \
+        copypng "$(atf_get_srcdir)/data/input-test-file-16-bit.png" /dev/stdout
+}
+
+atf_test_case strip_png_text_removes_tEXt_iTXt_zTXt_chunks_16_bit
+strip_png_text_removes_tEXt_iTXt_zTXt_chunks_16_bit_body() {
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-strip-png-text-16-bit.png" \
+        copypng -strip-PNG-text "$(atf_get_srcdir)/data/input-test-file-16-bit.png" /dev/stdout
+}
+
+atf_test_case copies_non_8_bit_files_when_in_compat_mode
+copies_non_8_bit_files_when_in_compat_mode_body() {
+    XCODE_HIGH_BIT_DEPTH_COMPAT=1 \
+    atf_check -s exit:0 -o inline:'libpng warning: Warning: Input PNG does not have an 8 bit input depth.  Please convert your PNG to 8-bit for optimal performance on iPhone OS.\n' \
+        copypng -compress "$(atf_get_srcdir)/data/input-test-file-16-bit.png" result.png
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-16-bit.png" cat result.png
+}
+
+atf_test_case exits_with_error_when_no_files
+exits_with_error_when_no_files_body() {
+    atf_check -s exit:1 -o inline:"ERROR: Can't find\n" \
+        copypng
+}
+
+atf_test_case exits_with_error_when_no_destination
+exits_with_error_when_no_destination_body() {
+    atf_check -s exit:1 -o inline:"ERROR: Destination file missing\n" \
+        copypng "$(atf_get_srcdir)/data/input-test-file-8-bit.png"
+}
+
+atf_test_case reads_relative_paths_to_pwd
+reads_relative_paths_to_pwd_body() {
+    cp "$(atf_get_srcdir)/data/input-test-file-8-bit.png" input.png
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-8-bit.png" \
+        copypng input.png /dev/stdout
+}
+
+atf_test_case warns_about_unknown_options
+warns_about_unknown_options_body() {
+    atf_check -s exit:0 -o inline:'WARNING: Ignoring unknown option -totally_legit_option' \
+        copypng -totally_legit_option "$(atf_get_srcdir)/data/input-test-file-8-bit.png" result.png
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-8-bit.png" cat result.png
+}
+
+atf_test_case writes_relative_paths_to_pwd
+writes_relative_paths_to_pwd_body() {
+    atf_check -s exit:0 \
+        copypng "$(atf_get_srcdir)/data/input-test-file-8-bit.png" result.png
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file-8-bit.png" cat "$PWD/result.png"
+}
+
+atf_init_test_cases() {
+    atf_add_test_case compress_leaves_chunks_alone_8_bit
+    atf_add_test_case compress_works_with_strip_png_text_8_bit
+    atf_add_test_case skips_png_copies_the_file_8_bit
+    atf_add_test_case skips_png_ignores_compress_8_bit
+    atf_add_test_case skips_png_ignores_text_removal_option_8_bit
+    atf_add_test_case specifying_no_options_just_copies_8_bit
+    atf_add_test_case strip_png_text_removes_tEXt_iTXt_zTXt_chunks_8_bit
+
+    atf_add_test_case compress_leaves_chunks_alone_16_bit
+    atf_add_test_case compress_works_with_strip_png_text_16_bit
+    atf_add_test_case skips_png_copies_the_file_16_bit
+    atf_add_test_case skips_png_ignores_compress_16_bit
+    atf_add_test_case skips_png_ignores_text_removal_option_16_bit
+    atf_add_test_case specifying_no_options_just_copies_16_bit
+    atf_add_test_case strip_png_text_removes_tEXt_iTXt_zTXt_chunks_16_bit
+
+    atf_add_test_case copies_non_8_bit_files_when_in_compat_mode
+    atf_add_test_case exits_with_error_when_no_destination
+    atf_add_test_case exits_with_error_when_no_files
+    atf_add_test_case reads_relative_paths_to_pwd
+    atf_add_test_case warns_about_unknown_options
+    atf_add_test_case writes_relative_paths_to_pwd
+}
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-cat-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-cat-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..9ed058ce0cc47f3f00851d9011cb694d835a414c
GIT binary patch
literal 10496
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
bpEf$5Haed+I-fQ=pEf$5Haee1+I$)S(p-~o

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-16-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-16-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..5ae52cfc5f8fcf21052bc744fe7cda1cd66b8aba
GIT binary patch
literal 337
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9oCT0c(hU@GzeHj=SI14-?iy0WWg+Z8+Vb&Z8
z1_lP60G|+71_lO({|x`Z)UA|KLk0#0#*!evU<QY0H_{jw800-&978H@CC40PU|hY>
z<nf9FD;OpnsFz3%NeE#GW?=Xw>h<vDQ@!5|3=I4wt`Q|6nI$=?3?Zq-B?>NyC5c}*
z2ft-tV34i~i70U_Ey>6)VqmD4!|kc77g(U9d-8-n6N7{|i^+>DGd>0e2H(t(h!W@g
z+}zZ>5|E1+LNYRo6*7wz67v)?^GZ^S@)Aoj^YapO6iPrABtul{DR`DBWF!_VJZhMe
zmYA1Z`KV#8LSbosNouj4Pg3Fu1_lNRWP=$QKyLVLQ2)t@fjyV$<axi6lOWqXUHx3v
IIVCg!0B7!JGynhq

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-8-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-8-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..460cbaa57edbf82b780728d7dde475eb56f96ae0
GIT binary patch
literal 338
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9oCT0c(hU@GzeHj=SI14-?iy0WWg+Z8+Vb&Z8
z1_lP60G|+71_lO({|x`Z)UA|KLk0#0#*!evU<QY0H_{jw800-&978H@CC40PU|hY>
z<nf9FD;OpnsFz3%NeE#GW?=Xw>h<vDQ@!5|3=I4wt`Q|6nI$=?3?Zq-B?>NyC5c}*
z2ft-tV34T_i70W-&&^HED`8-$n8WR<s~1?HqkHm%J`;n4H;c*kmu>SH7#Msrk<~FU
zFoa}e7As^HD<tMAWagEm7Ud<DWaj53<|veaY)FQfsHfmrqL7hTtnjE|PFiAKa^<6j
zxeA4)`6a2vdOk^sCm0wQB#;eeWB|G0w?X|UBL?<drjzIWN=||Tz|+;wWt~$(699UP
BXu|*i

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-strip-png-text-16-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-strip-png-text-16-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..7b49fc3ab48174b705927ca0819b2643ac57ed63
GIT binary patch
literal 146
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9oCT0c(hU@GzeHj=SI14-?iy0WWg+Z8+Vb&Z8
z1_lP60G|+71_lO({|x`Z)UA|KLk0#0#*!evU<QY0H_{jw800-&978H@CC40PU|hY>
q<nf9FD;OpnsFz3%NeE#GW?=Xw>h<vDQ@!6H13X>*T-G@yGywp-2_}L7

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-strip-png-text-8-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compress-strip-png-text-8-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..7b49fc3ab48174b705927ca0819b2643ac57ed63
GIT binary patch
literal 146
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9oCT0c(hU@GzeHj=SI14-?iy0WWg+Z8+Vb&Z8
z1_lP60G|+71_lO({|x`Z)UA|KLk0#0#*!evU<QY0H_{jw800-&978H@CC40PU|hY>
q<nf9FD;OpnsFz3%NeE#GW?=Xw>h<vDQ@!6H13X>*T-G@yGywp-2_}L7

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-lzw.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-lzw.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..3b5b867f2f7b79ee0695a7caf0d3f9968a20b1db
GIT binary patch
literal 4048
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

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-none.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-none.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..5b78666697dd17763c54e4a408244645182c6bf9
GIT binary patch
literal 19790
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
H|NjF3GK}b=

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-packbits.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-compression-packbits.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..d99cf4532c48938b9db0876df4856cfdeec5c66b
GIT binary patch
literal 15854
zcmebD)M8j+z`(%p|3Ab30mSwH83q=DtRD@60Zaj))Hj+67)FC&Gzk8W2Ek|${2vX1
z(I6PD6v3_1(MoZ&Mi?y)M~lPJ;&8M$gmltJYlP7nVYEgVtr13RgwYydv_^mq+m2R>
zqm|-lr8rtCj#i4JmEvfnI9e%!$^j4_1nmMyas)YMU~nUNet#fcG3tW<|3|}MGz>s_
za5No^ri0OR0I3N_^TKFe7|jc#c>$CLKzOt~7%dM*)4^zY07?TOJX#)r$^#(=21aHE
zMg|532L=WPMkF>9BQpaF0|Ub}Lk0$Bs5ol_0|OhB&BVaKzy)Q4^b0bwfX(4xU|<kJ
z5*LNCL1u|T*&w^bq3RbHFfd3lvV!%t88R?PL)m?X3=A?*^&s;#plp!6K~OeGJQ(WE
zd4>!O#qI129y|;T%M2O7zystb1_lNg&A|YHj0_OSz`*0-lbM&#B*4Isn^#g4<nE*p
z5gDbxevW~Ofs=ua!H|I=F}b+FH`px%WT2<3vqEu@yAz0wz~8Qc9nWxC*CRkd0U=Hl
zOE9^hsDy!mF@S-A!8j$gIGKTgv4w$wA*Z~g03`l_fq_9JDI3IQ0tKN+QAA`E0|S!;
zNIV_F)&a4TAZ$?3ilpS`r7$osf!th>lA8izA7Nl%=qM{qO<`bQ_F-UPXe-N1EoWe0
zzQVx3ppsLXo5{ey`~zf8ZfasN0|N^WNW3I9IfH?L1+<Tarzj-InSp`DhJk^DCmo5M
zgv2gMttbKc+Bv_VvM4h>qeMX?SyRE#($Ye~BegsywWLHhATc>Ru_#5sIX|}`F|U$=
z0pe$nE(Re`*eZCsI-40<nwjYu=|Q8Buq0RoVIm?j3K~D31Ho~|D0T)RhR}}?%U{I6
zVDXiKfq4Q#ENLbK!}eAN28mk;F_i@j4E!w&4BO5l`9}<tUNTBb3as??%gf94GE<ZF
zKmiK3h@b+vO56-2`}9Ee!NX3$B{eOvG^a!Xl&X{SbMi}z6p9NHlT#IR(GxM*8j+lZ
z<PM#n)U?#1)V$<Wg|N)j^31$+1?T*{l+2RM{5*xsJX|qMrZyxufS8bU&A`AQyyPE)
zNW30{z<Ch{=C@}UScJJ5m}BOFiUfGP`EZ6YfO1~A{BuaU2blm)8DIv2VCrXJU|=fF
zOb4eQ=b#XU<kF%th&(7;GO#jmG4L~pFi0}UF(@-=Fz7NEF_<%0GdM7~GI%lgGlVci
zGQ=??Gh{I2G88eCGt@9NGPE&tGfZHZ$}o#zKEo1*l?>|`HZg2x*u!v;;TXedh6@Z=
z8E!K?V0g;#n&AV(H-_JgjEwAzyo|z(l8o|<s*Ku<MvNAWc8so!K8!((k&Fq9>5O@d
zrHnO<&5YfQlNe_)E@WKExRG%u<3Yxgj29ViGCpK{$@q!!7ZWoR50eO!ER!0OK9dEL
zBa=5%2vaOmI#VH26;lgSAJYt`MNDg$wlN)KI?Z&I=>gMgrmxHl%-qak%!<sq%ofbf
z%>K+#%xTO;%yrCN%+r_`F|T9Z#eAIkGV=rGH_Sg-*jR*F6j*dwtXVu*LRpeo3R&t{
zdRS($tYF#3a)jkF%R`nAEdN+}S!GzYS*=(-StD4}S<6}5Sf{ZrW8KPnl=Uj>Q`T>6
zY;0m|>TKq09&C|pS!~s8J#2H?*0UX8yU6yK?JGMwyCl0dyDhsvdm?)YdmH;q_BHJL
z*)Op_W&gp!%^}ZW#Noyf#gWI+#4(Ly6~{h~OB~NResc<Ns&ZO!`g5jmR&w@pF5%q8
zd7kqr=Wi}SE_E(jt`M#)u12mIT<f@wa^2zj%+1ZM#BIqP$eqdEz&(R|1NRB;hulAT
zgm|=goOxn+N_qNtmh&9oxykdHmzP(K*MT>Rw}iKkcO~y(-g~@1_=NfN_&oVi`0Dv)
z^KIk1#P^P$lV6qJkw1>VihmmaX8!a1Zv;36)C8Ob5(Vl6W(({TxGwNjP*~7V&|ffD
zut#u};7P$3LhM3nLast7LM=jzg$@fn7G@S!7Iqd+7H$?^B79W%sR)~hx`?MpmPohA
zT9I=iA4G*jO+>>)D@13D?iGC?#w?~L<|&pV)-Se6?3&mwaanOk@l^3n@pa;t#J@{O
zOE^fRN_0uAm$)kNOHx77RWe(0qU3hTyHYGtT2g^h<x=ycj!M0e7Lm4=PL}SH-XwiX
zhDk<CCP=1QX0gl}nXj^PvhK14vNL55%f68llXH;ElA9v8Pwu6>u)Ljoru-E7{qnCA
zL=_wraujAL98vh7D5L11SgN>C@topsC3U4xr6#5IN_UmHlr5Cgl&2^kQvRSKui~px
zqq17%mMW*Jg=&WCbk*ak-__LB!qwW<wyV8Rmr(aquTo#Fen*2>!(O9MW0A%cO*Tyn
z&1}uNnisT~v`n=!v}S9a*Jjc-)6UeMt9?<2RmV~%PiK+NbzL4^N8K{r)w&P$#Podh
zn)J5oz0+6GkJ6v0e_a2cfvG``!4iYphC+s3hE0aM3_lrZ86_LdHo9WWYwTuRZ@k0!
zqlvajs>wW)8>YghzNYP_hfM#PnVS`vtuuRRu40~GKF9pJg@{FfMUTY^OIAxK%X-T_
zmOrh`tV*mlS-rQ`wa&I)W&OfN-6qv$iOpkMCEG;Xg|-ju6zmf07T7(oSF}&GUu6Ht
zLD?b2VVT2oM@`2p$2E@coD7_boVGfBceZk_bw1$2?Bedy<#Ntd$Tie;mg_w?CAW09
z)ovf$P2H>A4|uS8czaCrxb7+Ine4gJ^MjYUSFP6(ZyxVp?^)iDe6)Oue0KRV`Fi<I
z_Pyh$>X+xY-JikV(|@x6-2nA~!hqd@Y=HrRvjd+683xq^9S;@`jt^cH{4K;Oq(9_#
zs77dM=%FzFu$ZuwVc)}D!Y744h|rIyjW``C6`2{iBZ@sLENWTQ*J#)1snJhkOk>(&
zuEnayR>Yo+lZwlU+Z)dxpBTS6fi)pKVO7GPME}G^iC>dEljbCSNOn%1p8Pt+A!SO+
z%T(LcNvY4%Y||#Cy-2rBpPc?O!#-nL#+yv%%vqTqvpllqXMNB1&t9JWKPNnAeJ)3C
zLhjByp}g$8Bl&Xq75Ntnv<un_9u!&?PA&XU<XyC^n6Wsvct?pyNkPe(QjOBq(uZYs
zWwXnEl!ujXt`Mxqt2k4sRoPkjyvnU=X*ElAa`mAa#hS*NhqaEi3+ou`lIjlCE7!Nw
zKW%VtSkcJUnB91`$)IUc)0gJ(=3OnaEe$P?Tish%xAC<VwOwzwZlB-5(vjJ5uG6@4
zX6L`Il&(|V2Hn%T|MVpHoa!~~ozeThFRkxfzghph32YPcCS03nKXJt*!AVt<9#8h2
zylslYl&&dXrp8Y_In89+{OMfNOQ%1W;WJ~$OqH1vX8xI#G3)AVr`hZ0$js@S^L=j0
z+)MKu=B=AAJHLDWuLYS4ZY*?PxNVWzqG^lS7MCr4wj^xH@ue0^S1yxU*1hcS^1S5_
zRs^j$veJCz%2hI}`d2fpE?xa{P0X4LYhBjvSf{&g;d-(4-5VG-lx}#nF=6AiP2QUh
zZMN9FZj0)cIa`Idc5P$aR=MrN_KfWhc0}&DxYKLrp<ULyw(i#3y?l@2p4odv_xA7O
z+Sju0|Ng4|Uk?-<cyloQ;NwH_hi)H^IDF+u;E{7jy^o$a=63AxamVBPPuQN=bJFVM
z&Qlhrwx2dTz3q(YnXP9{&u%?uc5d5w^Yc3{SYFt5(dOd5OZJxzUUs>B?26}=(^vhj
zUc451?Z)+(>kn?E+<0*_=jO*-Ww(CcZn(pGr|Yi3-D&q^?k&2nd4K%_vj=-0x;#Ad
zDEQIs$H|XhKPi6l=V{9`-e=RE%RgWF!sx}Gmu@dFyo!GH^mW1O-*4L93cj85PUGE{
z_YUvRe2Dn)^kdP-|DSq3OMYJd#pKJOuK{20earp!`+L_9$sa3zTKqizEBx2<-{pVU
U|IGNS`FGbp?|*mx=l=f>0NY#vp#T5?

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-extracted-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-extracted-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..0713bd9437bc536769973abb2a8da7a21849f971
GIT binary patch
literal 814
zcmebD)MAifVqmD4^Y$VmF9QQlv%$OgFM2Gm8Vn?omal978o&1cim&op|1G{&f8|$y
z)c?TO_E~@3(FLpDeb#?C?95<fVBlyrcq9Ldtua(0XT{xx*X*<YE+#}I@t?n_zz7bE
zp=|&^0|O&710w?iLjwZ?10xcfiIJIsg@J+L8508oGgO>|fq{Vy%4T9<U=U<vVE~Eo
zF*7g-LB&C4i9*>R{bEqI00RSqI8^;RCI$v6Mpm%B*O(X>q@nD4ObiS%Q1u{lY@uwB
zT|rPbNSuLzfx!dhUL=}>0RmkZ7#NVTBLf2iG6uQVhk=1%0s{lX6$S<d2}TBnNJa*R
MS&R$}w;3520Haqm_y7O^

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-failed_requirements.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-failed_requirements.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..afb558e6151b72849c8f80e0e421fe35ade70b34
GIT binary patch
literal 12776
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
P59^bH_=NC4&bI;pqv*ad

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-image.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-image.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..233ffb6404ae252a2fc031ef6bce4879940801e9
GIT binary patch
literal 11654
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

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-single-image.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-single-image.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..5671653ae0c579568b4f44dba0ca07d0011d526e
GIT binary patch
literal 2898
zcmebD)M7~EWMHV6^Y)UXAcKKG%Z9b}7sDlMggAM&-#uaTHTe1eDgUGY<^SCO^#3%x
z4EYmUvTsMt!5L7a;X^|D;b1ZRpg-%>iN(^aJloBSh0}i9m45ZVx<B-P*x%@{`ACd1
zU5B@?xc`MAOL+5t+9dfElokyc84P$DHeB2P!q2TwkX7c)9p449u^+bo+y3kRtNPXd
z*WzcyS3PtWVH`CGUto=f5%K9LIpN3u`H3Pt3JEDP8R9)T2DARLi}ft~-^jx7?LP~n
z00RRfGXo<71H%CZ1_nkXHWMQ=0}BHKLkb%M12a^dgMop84a#O>U|<krWML3tU|`t8
z#=sy16$hCm3T1=zi$U333=9n7Q1v-%3=C3?tYCXX*cce3q3jqo1_l|ZdXPD`P&UY}
zASfFo{@^$xLmmSI0}nd`7~BB4oq>S?MsqMgpa%m310n3gz`)>11Xg5VU;z0)fPsNw
z1_J}b0|o{L4Mqlr0!9Xg9Uw<BF)(;AF)&PEVqmz##K54+%)pSx%)qdnnSlWmke)0I
z43k(G7;dvLFsQIHFyyi_Ffjc04rXE~@UL)XWRPNDU@$B$DewoG#lVmj;_nJ##RvJj
zg8UdC52l$61Du^b88ibtb6puUOMG)(84OEG5`7u83UZ5sKpHetQgfUbv~t}l0zl5y
za!$((0fip}1L3#^=^zx>D>z7t>j(}+Tsv?e;@X3Qw7C8O@(naTLH-<#YX$~N;@XCb
waK4_xMOs|Da3SJahYJzcCS0V&^%GEGffU!EJPe9+NUr7}n5RMNM^3&50B7F<0{{R3

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-too-many-images.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-hidpi-too-many-images.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..7e4ccb6e0633bae385bba848357b86f747606475
GIT binary patch
literal 14130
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
Dx@Q%4

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-cat-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-cat-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..aaf2e7972ae0b8a0de50546097292729403d9abb
GIT binary patch
literal 13992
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
F1ON&k!|(tA

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-different-dpi-cat-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-different-dpi-cat-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..f3cd5c33066b0c2e9676ebbce7f001aeaccd3b4a
GIT binary patch
literal 4310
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

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-different-size-cat-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-different-size-cat-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..b9e2926faa0cb5024c19da5dd0cfc30afee26da0
GIT binary patch
literal 3742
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
WRUaQ}ugVtMlS1!Rfm$}WdQSk6xI-2I

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-hidpi.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-hidpi.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..8d06df022e2cb1178c1a43dde64f0b448841dca2
GIT binary patch
literal 5240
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
P5Cg+PAqIx0LJSN59MO^s

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-strip-png-text-16-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-strip-png-text-16-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..60534d1f3d62023bf4e5cb9547a4dfcc22003865
GIT binary patch
literal 283
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9o0X7B(hF?F|&ShX=;4JWnEM{Qf76xHPhFNnY
z7#JANdb&7<RLpsMdt)z)ArH&JhtKD4KKDc6+6p~qGggxqAMf4X_CLJj`M=uR|Mtl#
z+}C1=VSK>F5YDiJ>3}H1I)(z)25mBg-feqp``hi`yLYc8_g!M6#3W=Vd}j{*!Bst_
T(A1HEfq}u()z4*}Q$iB}dzo52

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-strip-png-text-8-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-strip-png-text-8-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..5d5be4234c1bff490e5658f5d2d9b04d979ce91a
GIT binary patch
literal 243
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9o4mJh`hE<t`_ZS!$I14-?iy0WWg+Z8+Vb&Z8
z1_p+uo-U3d6?5L++$hNG$aC1?)Zgzl@yFQMq!ic|`+VPKe&XWSx9QJqSuZfnV#;9j
zW!%!Rj3LS)m_c`eW`o!T5eM!Jt_7?nc%<{He>m5xU;qD)iGV^p(lrLtSZkk$J>AB@
Pz`)??>gTe~DWM4fT5?N(

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-100dpi.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-100dpi.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..27e3e5b47f877bcca4ec9c022e0ac72c380bbad5
GIT binary patch
literal 1132
zcmebD)M9wR#K2H7=j}yDUIqi6BOChcU-(LK+RswhajpE>xku+-y|(}NivP*{|Ia>M
z=g#^0nswWsuT0VZsv33c_a2zGKQ7^Py#9u#>&0(ik^aW;?z8^GQNz(f4G}DcpfEqM
zVVeC5zPA3O97?Ir^7d_8&AsN|Yo^uzcO7`OUvI;&^~7^0$eq8azz7QOQG>xjA;7@E
z$jrdVz`)SJz`($W#Aae-W?*4pVA#gYz`zU@=U`x9V1u%m7#J7?8Ce)WV)vLC7=)nW
zAhSfFY><92C|iJmfk7OqejhUfgA^kx*xqH#3=Gmx_Bv(;1{tV&kU6$cHps3ZC>tdH
z;5Z{g9s>izKV}9nNCCN>fq?-=b1*<)ECT}rGLB?mU_izox2G~NFdSlFV322IV5nha
zV7SW2z@W#(z|an|^uKp76GMT2g)1Y26axc;VR1=;Kga<L3~3?$t{_%?kiRR)4e{|{
zn#nN0+1ZmpGr%*~l|i$_H`kTHu%sl>mqDu_w>Su-K{F*a$B98J*R3J|WWAPiT4o5y
HDh37sSmV(`

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-16-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-16-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..8355dbddf78d7c097e951eec6bac9daa63ebc63b
GIT binary patch
literal 474
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9o0X7B(hF?F|&ShX=;4JWnEM{Qf76xHPhFNnY
z7#JANdb&7<RLpsMdt)z)ArH&JhtKD4KKDc6+6p~qGggxqAMf4X_CLJj`M=uR|Mtl#
z+}C1=VSK>F5YDiJ>3}H1I)(z)25mBg-feqp``hi`yLYc8_g!M6#3W=Vd}j{*!Bst_
z(A1HEfq}ooHKHUWvm_^#Atbf9M8PGoB=PI!;I|A64ANC05haeLB^mie3=9=>xIK0C
z0t<9>PoB_cVvz7=F?o??#>c?G;F}o|QR1ARo12<f!T<sx8JWcjnZ*i;c?y|%C8<Su
zi6xo&d5Jj+B_IouAu9D0JWCWZ5{nfcHOxs%%uB9()G$|}ur$9UwOG$5De(jY1A_#z
i!Hf(bH~coJ|766#p38LdykE&lkY%2(elF{r5}E+QJ(}+T

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-4x4.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-4x4.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..c4c6b91dc040228017538756045d980269ae45e0
GIT binary patch
literal 368
zcmebD)M8L!U|^`2^ZWdP5Azv0Bo3;~Xg<VVv{1**EvJT|H=OgY00RRfGXo<70|N^K
z0|O%xn~9MbEcT0mfq@w+&cVRIzy@VAF)%O)GO~d6g2aWO;vlm`p=^+uVo){%69a=d
zRJ{xX1A`PJD_HL<1_lOcDEkuw1A`1yJ;)qeC>vx~5R?rPe{h_UA&-H9feFN6U|{e7
zxgCk-V1Ph||K7n&3<drbu8a&)3=9m0#U%y)5It!j{;nWae2~8@0|Ns?d_0(DG7NBb
z_GHiu@XU2(&@A!Ib!9LtDM|EY&??9+4gzV=Oi9ggV$jNUs|WyjTgy2uGX&&51_l5h
Crz-UT

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-8-bit.png b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-8-bit.png
new file mode 100644
index 0000000000000000000000000000000000000000..402463da552c22b012d114d81340e1cf972accb0
GIT binary patch
literal 435
zcmeAS@N?(olHy`uVBq!ia0y~yU~m9o4mJh`hE<t`_ZS!$I14-?iy0WWg+Z8+Vb&Z8
z1_p+uo-U3d6?5L++$hNG$aC1?)Zgzl@yFQMq!ic|`+VPKe&XWSx9QJqSuZfnV#;9j
zW!%!Rj3LS)m_c`eW`o!T5eM!Jt_7?nc%<{He>m5xU;qD)iGV^p(lrLtSZkk$J>AB@
zz`$SP8c`CGS(1~=5RzJ4qTrHPlK6FV@LL832AQgmh!W@g+}zZ>5(b8fIozJQdVvKx
zx+hQQGcibbvzTmu**1@Xfx$NuSseodLr6wuu|j6CLSmjmW?o5ZQC?z6W`15`jzS5@
zhGd9|dJ3K;3K@yT3XdA*q$TDhS3YW(t58^)Uy@p^=aZCpf`NfS0@+|j29O(m8`OU?
aVqni@I(go&<Rk+F1B0ilpUXO@geCyl35~%3

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..9d732a803ef5bbb61322b0dc6351cce6be408a6b
GIT binary patch
literal 3508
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

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file@2.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file@2.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..ebe8001a908ace33a3a750c32e90db3889e2f8fe
GIT binary patch
literal 1132
zcmebD)M9wR#K2H7=j}yDUIqi6BOChcU-(LK+RswhajpE>xku+-y|(}NivP*{|Ia>M
z=g#^0nswWsuT0VZsv33c_a2zGKQ7^Py#9u#>&0(ik^aW;?z8^GQNz(f4G}DcpfEqM
zVVeC5zPA3O97?Ir^7d_8&AsN|Yo^uzcO7`OUvI;&^~7^0$eq8azz7QOQG>xjA;7@E
z$jrdVz`)SJz`($W#Aae-W?*4pVA#gYz`zU@=U`x9V1u%m7#J7?8Ce)WV)vLC7=)nW
zAhSfFY><92C|iJmfk7OqejhUfgA^kx*xqH#3=Gmx_Bv(;1{tV&kU6$cHps3ZC>tdH
z;5Z{g9s>izKV}9nm;iD+0|Nt$=3s!pSOx|LWE{!Bz<`WFZck-kU^v9Uz#z}az)-`;
zz;Kn3fkBUnfuS8_>3{EFCWZq43Rgx3DFy}x!{U+xe~<$h7}7%gT|un)Ab(eo8{*@^
zG?QU~v$H3IW`Jj|D}!c<Z>}qYVM$4%FN0P=ZgCJugJw!<juV4cu3JR_$a*d3w9F8Y
HRSXOOo0HL+

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file@3.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file@3.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..e843807171380255eb1652cfce6861fa4c11fc2b
GIT binary patch
literal 1914
zcmebD)MDskWnie7^Y)UXAcKKG%Z9b}7sDlMggAM&-#uaTHTe1eDgUGY<^SCO^#3%x
z4EYmUvTsMt!5L7a;X^|D;b1ZRpg-%>iN(^aJloBSh0}i9m45ZVx<B-P*x%@{`ACd1
zU5B@?xc`MAOL+5t+9dfElokyc84P$DHeB2P!q2TwkX7c)9p449u^+bo+y3kRtNPXd
z*WzcyS3PtWVH`CGUto=f5%K9LIpN3u`H3Pt3JEDP8R9)T2DARLi}ft~-^jx7?LP~n
z00RRfGXo<71H%CZ1_nkXHWMQ=0}BHKLkb%M12a^dgMop84a#O>U|<krWML3tU|`t8
z#=sy16$hCm3T1=zi$U333=9n7Q1v-%3=C3?tYCXX*cce3q3jqo1_l|ZdXPD`P&UY}
zASfFo{@^$xLmmSI0}nd`7~BB4oq>S?MsqMgpa%m310n3gz`)>11Xg5VU;z0)fPsNw
z1_J}b0|o{L4Mqlr0!9Xg9Uw<BF)(;AF)&PEVqmz##K54+%)pSx%)qdnnSlWmke)0I
z43k(G7;dvLFsQIHFyyi_Ffjc04rXE~@UL)XWRPNDU@$B$DewoG#lVmj;_nJ##RvJj
zg8UdC52l$61Du^b88ibtb6puUOMG)(84OEG5`7u83UZ5sKpHetQgfUbv~t}l0zl5y
Na!$((0fip}0{|bir?3D3

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
new file mode 100755
index 000000000000..74cf293d6a77
--- /dev/null
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
@@ -0,0 +1,598 @@
+#!/usr/bin/env atf-sh
+
+usage_message=$(tiffutil)
+
+atf_test_case none_writes_out_tiff_with_no_compression
+none_writes_out_tiff_with_no_compression_body() {
+    expected_message="1 image written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -none "$(atf_get_srcdir)/data/input-test-file.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-none.tiff" cat out.tiff
+}
+
+atf_test_case none_with_too_many_filenames_fails_with_an_error
+none_with_too_many_filenames_fails_with_an_error_body() {
+    expected_message="Error: One input file name expected.\n$usage_message\n"
+    atf_check -s exit:1 -o inline:"$expected_message" tiffutil -none a.tiff b.tiff
+}
+
+atf_test_case lzw_writes_out_tiff_with_lzw_compression
+lzw_writes_out_tiff_with_lzw_compression_body() {
+    expected_message="1 image written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -lzw "$(atf_get_srcdir)/data/input-test-file.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-lzw.tiff" cat out.tiff
+}
+
+atf_test_case lzw_with_too_many_filenames_fails_with_an_error
+lzw_with_too_many_filenames_fails_with_an_error_body() {
+    expected_message="Error: One input file name expected.\n$usage_message\n"
+    atf_check -s exit:1 -o inline:"$expected_message" tiffutil -lzw a.tiff b.tiff
+}
+
+atf_test_case packbits_writes_out_tiff_with_packbits_compression
+packbits_writes_out_tiff_with_packbits_compression_body() {
+    expected_message="1 image written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -packbits "$(atf_get_srcdir)/data/input-test-file.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-packbits.tiff" cat out.tiff
+}
+
+atf_test_case packbits_with_too_many_filenames_fails_with_an_error
+packbits_with_too_many_filenames_fails_with_an_error_body() {
+    expected_message="Error: One input file name expected.\n$usage_message\n"
+    atf_check -s exit:1 -o inline:"$expected_message" tiffutil -packbits a.tiff b.tiff
+}
+
+atf_test_case cat_with_one_file_writes_out_tiff_with_copy_of_file
+cat_with_one_file_writes_out_tiff_with_copy_of_file_body() {
+    expected_message="1 image written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat "$(atf_get_srcdir)/data/input-test-file.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_multiple_files_writes_out_tiff_with_images_combined_in_one_file
+cat_with_multiple_files_writes_out_tiff_with_images_combined_in_one_file_body() {
+    expected_message="3 images written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-cat-file.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_multiple_files_and_multiple_images_writes_out_tiff_with_images_combined_in_one_file
+cat_with_multiple_files_and_multiple_images_writes_out_tiff_with_images_combined_in_one_file_body() {
+    expected_message="4 images written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/expected-cat-file.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-cat-file.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_multiple_files_issues_warning_if_all_not_same_dimensions
+cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
+    expected_message="Warning: Sizes of concatenated images are not the same; this will lead to problems in choosing the appropriate image in some cases.
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file.tiff: 64x64 points (64x64 pixels, 72x72 dpi)
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file-4x4.tiff: 4x4 points (4x4 pixels, 72x72 dpi)
+2 images written to out.tiff.
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file-4x4.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same
+cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
+    expected_message="2 images written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file@3.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-hidpi.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_multiple_files_warning_calculates_points_based_on_72_dpi
+cat_with_multiple_files_warning_calculates_points_based_on_72_dpi_body() {
+    expected_message="Warning: Sizes of concatenated images are not the same; this will lead to problems in choosing the appropriate image in some cases.
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file.tiff: 64x64 points (64x64 pixels, 72x72 dpi)
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file-100dpi.tiff: 92.16x92.16 points (128x128 pixels, 100x100 dpi)
+2 images written to out.tiff.
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file-100dpi.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-dpi-cat-file.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_hidpi_mode_writes_image_with_normalized_dpi
+cat_with_hidpi_mode_writes_image_with_normalized_dpi_body() {
+    expected_message="2 images written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cathidpicheck \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file@2.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-image.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_hidpi_mode_issues_warning_when_images_do_not_meet_requirement
+cat_with_hidpi_mode_issues_warning_when_images_do_not_meet_requirement_body() {
+    expected_message="Warning: Sizes of concatenated images do not follow Aqua guidelines for resolution independent multi-image TIFFs.
+         Please provide two images, one with exactly twice the pixel width as the other.
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file.tiff: 64x64 points (64x64 pixels, 72x72 dpi)
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file@3.tiff: 64x64 points (192x192 pixels, 216x216 dpi)
+2 images written to out.tiff.
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cathidpicheck \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file@3.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-failed_requirements.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_hidpi_mode_issues_warning_when_too_few_images
+cat_with_hidpi_mode_issues_warning_when_too_few_images_body() {
+    expected_message="Warning: Sizes of concatenated images do not follow Aqua guidelines for resolution independent multi-image TIFFs.
+         Please provide two images, one with exactly twice the pixel width as the other.
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file@3.tiff: 64x64 points (192x192 pixels, 216x216 dpi)
+1 image written to out.tiff.
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cathidpicheck \
+        "$(atf_get_srcdir)/data/input-test-file@3.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-single-image.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_hidpi_mode_issues_warning_when_too_many_images
+cat_with_hidpi_mode_issues_warning_when_too_many_images_body() {
+    expected_message="Warning: Sizes of concatenated images do not follow Aqua guidelines for resolution independent multi-image TIFFs.
+         Please provide two images, one with exactly twice the pixel width as the other.
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file.tiff: 64x64 points (64x64 pixels, 72x72 dpi)
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file@2.tiff: 64x64 points (128x128 pixels, 144x144 dpi)
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file@3.tiff: 64x64 points (192x192 pixels, 216x216 dpi)
+3 images written to out.tiff.
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cathidpicheck \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file@2.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file@3.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff" cat out.tiff
+}
+
+atf_test_case cat_with_size_check_suppressed_does_not_issue_warning
+cat_with_size_check_suppressed_does_not_issue_warning_body() {
+    expected_message="2 images written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -catnosizecheck \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file-4x4.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" cat out.tiff
+}
+
+atf_test_case dump_displays_verbatim_info_about_one_image
+dump_displays_verbatim_info_about_one_image_body() {
+    expected_message="Magic: 0x4949 <little-endian> Version: 0x2a <ClassicTIFF>
+Directory 0: offset 12456 (0x30a8) next 0 (0)
+ImageWidth (256) SHORT (3) 1<64>
+ImageLength (257) SHORT (3) 1<64>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<32773>
+Photometric (262) SHORT (3) 1<2>
+FillOrder (266) SHORT (3) 1<1>
+StripOffsets (273) LONG (4) 1<8>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<64>
+StripByteCounts (279) LONG (4) 1<12448>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+ResolutionUnit (296) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+SampleFormat (339) SHORT (3) 4<1 1 1 1>
+ICC Profile (34675) UNDEFINED (7) 3144<00 00 0xc 0x48 0x4c 0x69 0x6e 0x6f 0x2 0x10 00 00 0x6d 0x6e 0x74 0x72 0x52 0x47 0x42 0x20 0x58 0x59 0x5a 0x20 ...>
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -dump \
+        "$(atf_get_srcdir)/data/expected-compression-packbits.tiff"
+}
+
+atf_test_case dump_displays_verbatim_info_about_multiple_images
+dump_displays_verbatim_info_about_multiple_images_body() {
+    expected_message="Magic: 0x4949 <little-endian> Version: 0x2a <ClassicTIFF>
+Directory 0: offset 9444 (0x24e4) next 13116 (0x333c)
+ImageWidth (256) SHORT (3) 1<64>
+ImageLength (257) SHORT (3) 1<64>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<8>
+Photometric (262) SHORT (3) 1<2>
+FillOrder (266) SHORT (3) 1<1>
+StripOffsets (273) LONG (4) 1<8>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<64>
+StripByteCounts (279) LONG (4) 1<98>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+ResolutionUnit (296) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+SampleFormat (339) SHORT (3) 4<1 1 1 1>
+ICC Profile (34675) UNDEFINED (7) 3144<00 00 0xc 0x48 0x4c 0x69 0x6e 0x6f 0x2 0x10 00 00 0x6d 0x6e 0x74 0x72 0x52 0x47 0x42 0x20 0x58 0x59 0x5a 0x20 ...>
+
+Directory 1: offset 13116 (0x333c) next 13760 (0x35c0)
+ImageWidth (256) SHORT (3) 1<128>
+ImageLength (257) SHORT (3) 1<128>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<8>
+Photometric (262) SHORT (3) 1<2>
+StripOffsets (273) LONG (4) 8<3504 3572 3640 3708 3776 3841 3906 3971>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<16>
+StripByteCounts (279) LONG (4) 8<68 68 68 68 65 65 65 65>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+Predictor (317) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+
+Directory 2: offset 13760 (0x35c0) next 0 (0)
+ImageWidth (256) SHORT (3) 1<192>
+ImageLength (257) SHORT (3) 1<192>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<8>
+Photometric (262) SHORT (3) 1<2>
+StripOffsets (273) LONG (4) 20<4310 4382 4454 4526 4598 4670 4742 4814 4886 4958 5031 5099 5167 5235 5303 5371 5439 5507 5575 5643>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<10>
+StripByteCounts (279) LONG (4) 20<72 72 72 72 72 72 72 72 72 73 68 68 68 68 68 68 68 68 68 33>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+Predictor (317) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -dump \
+        "$(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff"
+}
+
+atf_test_case dump_supports_multiple_images
+dump_supports_multiple_images_body() {
+    expected_message="*** $(atf_get_srcdir)/data/expected-compression-packbits.tiff
+Magic: 0x4949 <little-endian> Version: 0x2a <ClassicTIFF>
+Directory 0: offset 12456 (0x30a8) next 0 (0)
+ImageWidth (256) SHORT (3) 1<64>
+ImageLength (257) SHORT (3) 1<64>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<32773>
+Photometric (262) SHORT (3) 1<2>
+FillOrder (266) SHORT (3) 1<1>
+StripOffsets (273) LONG (4) 1<8>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<64>
+StripByteCounts (279) LONG (4) 1<12448>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+ResolutionUnit (296) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+SampleFormat (339) SHORT (3) 4<1 1 1 1>
+ICC Profile (34675) UNDEFINED (7) 3144<00 00 0xc 0x48 0x4c 0x69 0x6e 0x6f 0x2 0x10 00 00 0x6d 0x6e 0x74 0x72 0x52 0x47 0x42 0x20 0x58 0x59 0x5a 0x20 ...>
+
+*** $(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff
+Magic: 0x4949 <little-endian> Version: 0x2a <ClassicTIFF>
+Directory 0: offset 9444 (0x24e4) next 13116 (0x333c)
+ImageWidth (256) SHORT (3) 1<64>
+ImageLength (257) SHORT (3) 1<64>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<8>
+Photometric (262) SHORT (3) 1<2>
+FillOrder (266) SHORT (3) 1<1>
+StripOffsets (273) LONG (4) 1<8>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<64>
+StripByteCounts (279) LONG (4) 1<98>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+ResolutionUnit (296) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+SampleFormat (339) SHORT (3) 4<1 1 1 1>
+ICC Profile (34675) UNDEFINED (7) 3144<00 00 0xc 0x48 0x4c 0x69 0x6e 0x6f 0x2 0x10 00 00 0x6d 0x6e 0x74 0x72 0x52 0x47 0x42 0x20 0x58 0x59 0x5a 0x20 ...>
+
+Directory 1: offset 13116 (0x333c) next 13760 (0x35c0)
+ImageWidth (256) SHORT (3) 1<128>
+ImageLength (257) SHORT (3) 1<128>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<8>
+Photometric (262) SHORT (3) 1<2>
+StripOffsets (273) LONG (4) 8<3504 3572 3640 3708 3776 3841 3906 3971>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<16>
+StripByteCounts (279) LONG (4) 8<68 68 68 68 65 65 65 65>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+Predictor (317) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+
+Directory 2: offset 13760 (0x35c0) next 0 (0)
+ImageWidth (256) SHORT (3) 1<192>
+ImageLength (257) SHORT (3) 1<192>
+BitsPerSample (258) SHORT (3) 4<8 8 8 8>
+Compression (259) SHORT (3) 1<8>
+Photometric (262) SHORT (3) 1<2>
+StripOffsets (273) LONG (4) 20<4310 4382 4454 4526 4598 4670 4742 4814 4886 4958 5031 5099 5167 5235 5303 5371 5439 5507 5575 5643>
+Orientation (274) SHORT (3) 1<1>
+SamplesPerPixel (277) SHORT (3) 1<4>
+RowsPerStrip (278) SHORT (3) 1<10>
+StripByteCounts (279) LONG (4) 20<72 72 72 72 72 72 72 72 72 73 68 68 68 68 68 68 68 68 68 33>
+XResolution (282) RATIONAL (5) 1<72>
+YResolution (283) RATIONAL (5) 1<72>
+PlanarConfig (284) SHORT (3) 1<1>
+Predictor (317) SHORT (3) 1<2>
+ExtraSamples (338) SHORT (3) 1<1>
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -dump \
+        "$(atf_get_srcdir)/data/expected-compression-packbits.tiff" \
+        "$(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff"
+}
+
+atf_test_case dump_with_an_output_filename_fails_with_an_error
+dump_with_an_output_filename_fails_with_an_error_body() {
+    expected_message="Error: Can't specify output file name for -info, -verboseinfo, or -dump.\n$usage_message\n"
+    atf_check -s exit:1 -o inline:"$expected_message" tiffutil -dump \
+        "$(atf_get_srcdir)/data/expected-compression-packbits.tiff" -out foo.tiff
+}
+
+atf_test_case extract_writes_image_at_offset_to_file
+extract_writes_image_at_offset_to_file_body() {
+    expected_message="1 image written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -extract 1 \
+        "$(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff"
+    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-extracted-file.tiff" cat out.tiff
+}
+
+atf_test_case info_displays_directory_of_file_with_one_image
+info_displays_directory_of_file_with_one_image_body() {
+    expected_message="Directory at 0x28a
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: LZW
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -info \
+        "$(atf_get_srcdir)/data/expected-compression-lzw.tiff"
+}
+
+atf_test_case info_displays_directory_of_file_with_multiple_images
+info_displays_directory_of_file_with_multiple_images_body() {
+    expected_message="Directory at 0x6a
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+Directory at 0xe12
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+Directory at 0x1bba
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+Directory at 0x2962
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -info \
+        "$(atf_get_srcdir)/data/expected-multi-image-cat-file.tiff"
+}
+
+atf_test_case info_supports_multiple_images
+info_supports_multiple_images_body() {
+    expected_message="*** $(atf_get_srcdir)/data/expected-compression-lzw.tiff
+Directory at 0x28a
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: LZW
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+
+*** $(atf_get_srcdir)/data/expected-multi-image-cat-file.tiff
+Directory at 0x6a
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+Directory at 0xe12
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+Directory at 0x1bba
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+Directory at 0x2962
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: AdobeDeflate
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -info \
+        "$(atf_get_srcdir)/data/expected-compression-lzw.tiff" \
+        "$(atf_get_srcdir)/data/expected-multi-image-cat-file.tiff"
+}
+
+atf_test_case info_with_an_output_filename_fails_with_an_error
+info_with_an_output_filename_fails_with_an_error_body() {
+    expected_message="Error: Can't specify output file name for -info, -verboseinfo, or -dump.\n$usage_message\n"
+    atf_check -s exit:1 -o inline:"$expected_message" tiffutil -info \
+        "$(atf_get_srcdir)/data/expected-compression-packbits.tiff" -out foo.tiff
+}
+
+atf_test_case verboseinfo_is_just_info
+verboseinfo_is_just_info_body() {
+    expected_message="$(tiffutil -info "$(atf_get_srcdir)/data/expected-compression-lzw.tiff")\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -verboseinfo \
+        "$(atf_get_srcdir)/data/expected-compression-lzw.tiff"
+}
+
+atf_test_case missing_out_filename_treats_out_as_filename
+missing_out_filename_treats_out_as_filename_body() {
+    expected_message="Directory at 0x28a
+  Image Width: 64 Image Length: 64
+  Resolution: 72, 72 pixels/inch
+  Bits/Sample: 8
+  Sample Format: unsigned integer
+  Compression Scheme: LZW
+  Photometric Interpretation: RGB color
+  Extra Samples: 1<assoc-alpha>
+  FillOrder: msb-to-lsb
+  Orientation: row 0 top, col 0 lhs
+  Samples/Pixel: 4
+  Rows/Strip: 64
+  Planar Configuration: single image plane
+  ICC Profile: <present>, 3144 bytes
+"
+    cp "$(atf_get_srcdir)/data/expected-compression-lzw.tiff" -- -out
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -info -out
+}
+
+atf_test_case no_args_displays_usage
+no_args_displays_usage_body() {
+    expected_message="$usage_message\n"
+    atf_check -s exit:1 -o inline:"$expected_message" tiffutil
+}
+
+atf_init_test_cases() {
+    atf_add_test_case none_writes_out_tiff_with_no_compression
+    atf_add_test_case none_with_too_many_filenames_fails_with_an_error
+
+    atf_add_test_case lzw_writes_out_tiff_with_lzw_compression
+    atf_add_test_case lzw_with_too_many_filenames_fails_with_an_error
+
+    atf_add_test_case packbits_writes_out_tiff_with_packbits_compression
+    atf_add_test_case packbits_with_too_many_filenames_fails_with_an_error
+
+    atf_add_test_case cat_with_hidpi_mode_writes_image_with_normalized_dpi
+    atf_add_test_case cat_with_hidpi_mode_issues_warning_when_images_do_not_meet_requirement
+    atf_add_test_case cat_with_hidpi_mode_issues_warning_when_too_few_images
+    atf_add_test_case cat_with_hidpi_mode_issues_warning_when_too_many_images
+
+    atf_add_test_case cat_with_multiple_files_and_multiple_images_writes_out_tiff_with_images_combined_in_one_file
+    atf_add_test_case cat_with_multiple_files_issues_warning_if_all_not_same_dimensions
+    atf_add_test_case cat_with_multiple_files_warning_calculates_points_based_on_72_dpi
+    atf_add_test_case cat_with_multiple_files_writes_out_tiff_with_images_combined_in_one_file
+    atf_add_test_case cat_with_size_check_suppressed_does_not_issue_warning
+
+    atf_add_test_case cat_with_one_file_writes_out_tiff_with_copy_of_file
+
+    atf_add_test_case extract_writes_image_at_offset_to_file
+
+    atf_add_test_case dump_displays_verbatim_info_about_one_image
+    atf_add_test_case dump_displays_verbatim_info_about_multiple_images
+    atf_add_test_case dump_supports_multiple_images
+    atf_add_test_case dump_with_an_output_filename_fails_with_an_error
+
+    atf_add_test_case info_displays_directory_of_file_with_one_image
+    atf_add_test_case info_displays_directory_of_file_with_multiple_images
+    atf_add_test_case info_supports_multiple_images
+    atf_add_test_case info_with_an_output_filename_fails_with_an_error
+
+    atf_add_test_case verboseinfo_is_just_info
+
+    atf_add_test_case missing_out_filename_treats_out_as_filename
+    atf_add_test_case no_args_displays_usage
+}
