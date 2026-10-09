From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darwin.graphics_cmds: fix issues identified in NixOS/nixpkgs#565702
Date: Fri, 09 Oct 2026 04:07:09 +0000
Message-ID: <571979.patch.0901f0c391bb@nixpkgs.nixlore.dev>
In-Reply-To: <571979@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979/commits/0901f0c391bb8b6514ffffd9000de33d81e2a1da
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix duplicate test body;
- Handle rational X and Y resolutions;
- Support files with different X and Y resolutions; and
- Match Apple’s tiffutil behavior in the above case (swapping them).
---
 .../gr/graphics_cmds/extra-bins/tiffutil      |  79 ++++++++++++++----
 .../by-name/gr/graphics_cmds/package.nix      |  10 ++-
 .../tests/data/expected-buggy-dpi-image.tiff  | Bin 0 -> 17100 bytes
 ...expected-multi-image-decimal-dpi-file.tiff | Bin 0 -> 7000 bytes
 .../expected-multi-image-weird-dpi-file.tiff  | Bin 0 -> 13796 bytes
 .../data/input-test-file-decimal-dpi.tiff     | Bin 0 -> 34090 bytes
 .../tests/data/input-test-file-weird-dpi.tiff | Bin 0 -> 27294 bytes
 .../gr/graphics_cmds/tests/tiffutil.sh        |  40 ++++++++-
 8 files changed, 109 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-buggy-dpi-image.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-decimal-dpi-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-weird-dpi-file.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-decimal-dpi.tiff
 create mode 100644 pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-weird-dpi.tiff

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
index 13571be4ad33..155fe75ca9f1 100755
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
@@ -1,6 +1,7 @@
 #!/usr/bin/env bash
 
 set -eu -o pipefail
+shopt -s extglob
 
 declare compression=()
 declare cmd=usage
@@ -56,16 +57,31 @@ check_hidpi_image_set() {
     done
 }
 
-get_dimensions() {
+get_props() {
     local src=$1
-    local out=$(@tiffinfo@ "$src")
-    @tiffinfo@ "$src" | @sed@ -nE -e 's/^ *Image Width: ([0-9]+) Image Length: ([0-9]+)$/\1x\2/p'
+    # tiffdump and tiffinfo inexplicably have no way to get the rational values for XResolution and YResolution.
+    # Using exiftool is verbose, but it beats parsing the values out of their output, and it gets the rational values.
+    @exiftool@ -g1 -l -api SaveBin=1 -json -ImageWidth -ImageHeight -XResolution -YResolution "$src" \
+       | @jq@ -c '.[0] | to_entries[] | select(.key | test("^IFD[0-9]+")) | .value | map_values(.rat // .val)'
+}
+
+get_dimensions() {
+    get_props "$1" | @jq@ --raw-output '"\(.ImageWidth)x\(.ImageHeight)"'
 }
 
 get_resolutions() {
-    local src=$1
-    local out=$(@tiffinfo@ "$src")
-    @tiffinfo@ "$src" | @sed@ -nE -e 's/^ *Resolution: ([0-9]+), ([0-9]+).*$/\1x\2/p'
+    get_props "$1" | @jq@ --raw-output '"\(.XResolution)x\(.YResolution)"'
+}
+
+set_resolution() {
+    local out=$1
+    local offset=$2
+
+    local dpi_x=$3
+    local dpi_y=$4
+
+    @exiftool@ -q -overwrite_original \
+        -IFD$offset:XResolution=$dpi_x_num/$dpi_x_dem -IFD$offset:YResolution=$dpi_y_num/$dpi_y_dem -- "$out"
 }
 
 usage() {
@@ -189,20 +205,40 @@ case $cmd in
               dim_y=$(@cut@ -dx -f2 <<< $dim)
 
               dpi=${dpis[$idx]}
+
               dpi_x=$(@cut@ -dx -f1 <<< $dpi)
+              dpi_x_num=$(@cut@ -d/ -f1 <<< $dpi_x)
+              dpi_x_denom=$(@cut@ -d/ -f2 <<< $dpi_x)
+
               dpi_y=$(@cut@ -dx -f2 <<< $dpi)
+              dpi_y_num=$(@cut@ -d/ -f1 <<< $dpi_y)
+              dpi_y_denom=$(@cut@ -d/ -f2 <<< $dpi_y)
+
+              pts_x=$(@bc@ -l -e "r($dim_x * 72 * $dpi_x_denom / $dpi_x_num, 5)")
+              pts_x=${pts_x/%+(0)/}
+              pts_x=${pts_x%.}
+
+              pts_y=$(@bc@ -l -e "r($dim_y * 72 * $dpi_y_denom / $dpi_y_num, 5)")
+              pts_y=${pts_y/%+(0)/}
+              pts_y=${pts_y%.}
 
-              pts_x=$((dim_x * 7200 / dpi_x))
-              pts_y=$((dim_y * 7200 / dpi_y))
-              if [[ "${pts_x: -2}" = "00" && "${pts_x: -2}" = "00" ]]; then
-                  pts="${pts_x: 0:-2}x${pts_y: 0:-2}"
-              else
-                  pts="${pts_x: 0:-2}.${pts_x: -2}x${pts_y: 0:-2}.${pts_y: -2}"
-              fi
+              # Apple’s tiffutil transposes the X and Y resolutions.
+              pts="${pts_y}x${pts_x}"
 
               sizes_seen[$pts]="${sizes_seen[$pts]+${sizes_seen[$pts]-} }$pts|$dpi"
               num_images=$((num_images + 1))
 
+              # Reformat transposed values for pretty printing.
+              dpi_x=$(@bc@ -l -e "r($dpi_x, 2)")
+              dpi_x=${dpi_x/%+(0)/}
+              dpi_x=${dpi_x%.}
+
+              dpi_y=$(@bc@ -l -e "r($dpi_y, 2)")
+              dpi_y=${dpi_y/%+(0)/}
+              dpi_y=${dpi_y%.}
+
+              dpi="${dpi_y}x${dpi_x}"
+
               tiff_infos+=("Image $((idx + 1)) in file $tiff: $pts points ($dim pixels, $dpi dpi)")
           done
       done
@@ -234,12 +270,21 @@ case $cmd in
       fi
 
       if ${options[normalize_dpi]}; then
-          for idx in $(seq 0 $((num_images - 1))); do
-              # 282 and 283 are the tag numbers for XResolution and YResolution respectively.
-              @tiffset@ -d $idx -s 282 72.0 -- "$outfile"
-              @tiffset@ -d $idx -s 283 72.0 -- "$outfile"
+          for idx in $(@seq@ 0 $((num_images - 1))); do
+              set_resolution "$outfile" $idx 72/1 72/1
           done
       fi
+
+      # Implement DPI swapping bug compatibility.
+      readarray -t dpis <<< $(get_resolutions "$outfile")
+      for idx in $(@seq@ 0 $((num_images - 1))); do
+          dpi=${dpis[$idx]}
+
+          dpi_x=$(@cut@ -dx -f1 <<< $dpi)
+          dpi_y=$(@cut@ -dx -f2 <<< $dpi)
+
+          set_resolution "$outfile" $idx $dpi_y $dpi_x
+      done
       ;;
    dump)
       for file in "${files[@]}"; do
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
index f85426199e92..1bbf24436618 100644
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
@@ -3,8 +3,11 @@
   atf,
   bashNonInteractive,
   coreutils,
+  exiftool,
   file,
+  gavin-bc,
   gnused,
+  jq,
   kyua,
   libtiff,
   oxipng,
@@ -35,15 +38,18 @@ stdenvNoCC.mkDerivation {
       --replace-fail '@oxipng@' ${lib.getExe oxipng}
 
     substitute extra-bins/tiffutil build/tiffutil \
+      --replace-fail '@bc@' ${lib.getExe' gavin-bc "bc"} \
       --replace-fail '@cp@' ${lib.getExe' coreutils "cp"} \
       --replace-fail '@cut@' ${lib.getExe' coreutils "cut"} \
       --replace-fail '@echo@' ${lib.getExe' coreutils "echo"} \
+      --replace-fail '@exiftool@' ${lib.getExe exiftool} \
+      --replace-fail '@jq@' ${lib.getExe jq} \
       --replace-fail '@tail@' ${lib.getExe' coreutils "tail"} \
       --replace-fail '@sed@' ${lib.getExe gnused} \
+      --replace-fail '@seq@' ${lib.getExe' coreutils "seq"} \
       --replace-fail '@tiffcp@' ${lib.getExe' libtiff "tiffcp"} \
       --replace-fail '@tiffdump@' ${lib.getExe' libtiff "tiffdump"} \
-      --replace-fail '@tiffinfo@' ${lib.getExe' libtiff "tiffinfo"} \
-      --replace-fail '@tiffset@' ${lib.getExe' libtiff "tiffset"}
+      --replace-fail '@tiffinfo@' ${lib.getExe' libtiff "tiffinfo"}
 
     chmod a+x build/*
 
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-buggy-dpi-image.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-buggy-dpi-image.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..2fa7b0383c7618c4469179269d5ddce5197449a9
GIT binary patch
literal 17100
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
JC^Gj&0RYw#DY^gv

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-decimal-dpi-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-decimal-dpi-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..2a8f542451ac5241758548905543f05dc87b68cc
GIT binary patch
literal 7000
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
WGx`zj^YMZI_5YdI<h_idy$t|Z0cX_!

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-weird-dpi-file.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/expected-multi-image-weird-dpi-file.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..9cf1a4416020529a2be302098b80538fb4b05417
GIT binary patch
literal 13796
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

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-decimal-dpi.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-decimal-dpi.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..1f36a75e94597e477f14b6ea7ea06403da6fc815
GIT binary patch
literal 34090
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
NIu|uM7e)SD6aXv@BlQ3P

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-weird-dpi.tiff b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/data/input-test-file-weird-dpi.tiff
new file mode 100644
index 0000000000000000000000000000000000000000..75c27dcbe252eef4dc4feb072d570fdf32c76340
GIT binary patch
literal 27294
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
V_M%36QKP-6(O%SOFN*wL6aelfA>#l5

literal 0
HcmV?d00001

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
index f85d739c1daa..f8e30459d335 100755
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
@@ -41,6 +41,14 @@ packbits_with_too_many_filenames_fails_with_an_error_body() {
     atf_check -s exit:1 -o inline:"$expected_message" tiffutil -packbits a.tiff b.tiff
 }
 
+atf_test_case cat_implements_buggy_dpi_handling
+cat_implements_buggy_dpi_handling_body() {
+    expected_message="1 image written to out.tiff.\n"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file-weird-dpi.tiff"
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-buggy-dpi-image.tiff" out.tiff
+}
+
 atf_test_case cat_with_one_file_writes_out_tiff_with_copy_of_file
 cat_with_one_file_writes_out_tiff_with_copy_of_file_body() {
     expected_message="1 image written to out.tiff.\n"
@@ -81,7 +89,7 @@ cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
 }
 
 atf_test_case cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same
-cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
+cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same_body() {
     expected_message="2 images written to out.tiff.\n"
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
@@ -102,6 +110,32 @@ cat_with_multiple_files_warning_calculates_points_based_on_72_dpi_body() {
     atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-different-dpi-cat-file.tiff" out.tiff
 }
 
+atf_test_case cat_with_multiple_files_warning_handles_different_x_and_y_dpi
+cat_with_multiple_files_warning_handles_different_x_and_y_dpi_body() {
+    expected_message="Warning: Sizes of concatenated images are not the same; this will lead to problems in choosing the appropriate image in some cases.
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file.tiff: 64x64 points (64x64 pixels, 72x72 dpi)
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file-weird-dpi.tiff: 46.08x64 points (64x64 pixels, 100x72 dpi)
+2 images written to out.tiff.
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file-weird-dpi.tiff"
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-weird-dpi-file.tiff" out.tiff
+}
+
+atf_test_case cat_with_multiple_files_warning_handles_noninteger_dpi
+cat_with_multiple_files_warning_handles_noninteger_dpi_body() {
+    expected_message="Warning: Sizes of concatenated images are not the same; this will lead to problems in choosing the appropriate image in some cases.
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file.tiff: 64x64 points (64x64 pixels, 72x72 dpi)
+ Image 1 in file $(atf_get_srcdir)/data/input-test-file-decimal-dpi.tiff: 6.78735x37.32685 points (64x64 pixels, 678.91x123.45 dpi)
+2 images written to out.tiff.
+"
+    atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
+        "$(atf_get_srcdir)/data/input-test-file.tiff" \
+        "$(atf_get_srcdir)/data/input-test-file-decimal-dpi.tiff"
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-decimal-dpi-file.tiff" out.tiff
+}
+
 atf_test_case cat_with_hidpi_mode_writes_image_with_normalized_dpi
 cat_with_hidpi_mode_writes_image_with_normalized_dpi_body() {
     expected_message="2 images written to out.tiff.\n"
@@ -570,10 +604,14 @@ atf_init_test_cases() {
     atf_add_test_case cat_with_hidpi_mode_issues_warning_when_images_do_not_meet_requirement
     atf_add_test_case cat_with_hidpi_mode_issues_warning_when_too_few_images
     atf_add_test_case cat_with_hidpi_mode_issues_warning_when_too_many_images
+    atf_add_test_case cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same
 
+    atf_add_test_case cat_implements_buggy_dpi_handling
     atf_add_test_case cat_with_multiple_files_and_multiple_images_writes_out_tiff_with_images_combined_in_one_file
+    atf_add_test_case cat_with_multiple_files_warning_handles_noninteger_dpi
     atf_add_test_case cat_with_multiple_files_issues_warning_if_all_not_same_dimensions
     atf_add_test_case cat_with_multiple_files_warning_calculates_points_based_on_72_dpi
+    atf_add_test_case cat_with_multiple_files_warning_handles_different_x_and_y_dpi
     atf_add_test_case cat_with_multiple_files_writes_out_tiff_with_images_combined_in_one_file
     atf_add_test_case cat_with_size_check_suppressed_does_not_issue_warning
 
