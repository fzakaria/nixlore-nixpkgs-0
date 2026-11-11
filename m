From: "Stefan Lendl" <git@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-brother-hl3140cw: honour CUPS job options
Date: Wed, 11 Nov 2026 21:21:50 +0000
Message-ID: <586909.patch.6b42e5172430@nixpkgs.nixlore.dev>
In-Reply-To: <586909@nixpkgs.nixlore.dev>
References: <586909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586909/commits/6b42e51724300db12d315c4c0959fd281fc7e6cf
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../hl3140cw/brother_lpdwrapper_hl3140cw.sh   | 72 +++++++++++++++++++
 pkgs/misc/cups/drivers/hl3140cw/default.nix   | 14 +++-
 2 files changed, 85 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/misc/cups/drivers/hl3140cw/brother_lpdwrapper_hl3140cw.sh

diff --git a/pkgs/misc/cups/drivers/hl3140cw/brother_lpdwrapper_hl3140cw.sh b/pkgs/misc/cups/drivers/hl3140cw/brother_lpdwrapper_hl3140cw.sh
new file mode 100644
index 000000000000..2b1244578378
--- /dev/null
+++ b/pkgs/misc/cups/drivers/hl3140cw/brother_lpdwrapper_hl3140cw.sh
@@ -0,0 +1,72 @@
+#!@bash@
+# CUPS filter: job user title copies options [file]
+# Brother's own wrapper passes the job options through brprintconf_hl3140cw,
+# which only writes to /opt/brother. This one writes the queue's PPD defaults,
+# then the job's options, into a per-job copy of the rc file instead.
+set -eu
+PATH=@path@
+base=@out@/opt/brother/Printers/hl3140cw
+opts=" $5 "
+ppd=${PPD:-}
+
+# $1 = PPD keyword; prints the job's value, else the PPD default.
+get() {
+  v=$(printf '%s' "$opts" | grep -o " $1=[^ ]*" | tail -n1 | cut -d= -f2-) || true
+  if [ -z "$v" ] && [ -r "$ppd" ]; then
+    v=$(sed -n "s/^\*Default$1: *//p" "$ppd" | head -n1)
+  fi
+  printf '%s' "$v"
+}
+
+page=$(get PageSize)
+if ! printf '%s' "$opts" | grep -q ' PageSize='; then
+  case $(printf '%s' "$opts" | grep -o ' media=[^ ]*' | tail -n1) in
+    *[Aa]4*) page=A4 ;;
+    *[Ll]etter*) page=Letter ;;
+    *[Ll]egal*) page=Legal ;;
+    *[Aa]5*) page=A5 ;;
+    *[Aa]6*) page=A6 ;;
+    *[Ee]xecutive*) page=Executive ;;
+  esac
+fi
+page=${page:-A4}
+case $page in
+  B5) page=ISOB5 ;;
+  A5Rotated) page=PRA5Rotated ;;
+esac
+reso=$(get BRResolution)
+case $reso in
+  600x2400dpi) reso=Fine ;;
+  *) reso=Normal ;;
+esac
+
+rc=$(mktemp "${TMPDIR:-/tmp}/brhl3140cwrc.XXXXXX")
+trap 'rm -f "$rc"' EXIT
+sed -e "s/^PageSize=.*/PageSize=$page/" \
+  -e "s/^BRResolution=.*/BRResolution=$reso/" \
+  "$base/inf/brhl3140cwrc" > "$rc"
+# rc key  PPD keyword
+while read -r key kw; do
+  v=$(get "$kw")
+  if [ -n "$v" ]; then sed -i "s/^$key=.*/$key=$v/" "$rc"; fi
+done <<'MAP'
+MediaType BRMediaType
+InputSlot BRInputSlot
+BRMonoColor BRMonoColor
+BRColorMatching BRColorMatching
+BRGray BRGray
+BREnhanceBlkPrt BREnhanceBlkPrt
+TonerSaveMode BRTonerSaveMode
+BRImproveOutput BRImproveOutput
+BRSkipBlank BRSkipBlank
+Brightness BRBrightness
+Contrast BRContrast
+RedKey BRRed
+GreenKey BRGreen
+BlueKey BRBlue
+Saturation BRSaturation
+MAP
+
+export BRPRINTERRCFILE=$rc
+if [ $# -ge 6 ]; then exec < "$6"; fi
+"$base/lpd/filterhl3140cw"
diff --git a/pkgs/misc/cups/drivers/hl3140cw/default.nix b/pkgs/misc/cups/drivers/hl3140cw/default.nix
index 13e801d1d480..bfc668bfa38c 100644
--- a/pkgs/misc/cups/drivers/hl3140cw/default.nix
+++ b/pkgs/misc/cups/drivers/hl3140cw/default.nix
@@ -11,6 +11,8 @@
   a2ps,
   coreutils,
   gawk,
+  gnugrep,
+  runtimeShell,
 }:
 
 let
@@ -97,7 +99,17 @@ stdenv.mkDerivation {
 
     cp brcupsconfpt1 $out/opt/brother/Printers/hl3140cw/cupswrapper/
     ln -s $out/opt/brother/Printers/hl3140cw/cupswrapper/brcupsconfpt1 $out/lib/cups/filter/brcupsconfpt1
-    ln -s $out/opt/brother/Printers/hl3140cw/lpd/filterhl3140cw $out/lib/cups/filter/brother_lpdwrapper_hl3140cw
+    substitute ${./brother_lpdwrapper_hl3140cw.sh} $out/lib/cups/filter/brother_lpdwrapper_hl3140cw \
+      --subst-var out \
+      --subst-var-by bash ${runtimeShell} \
+      --subst-var-by path ${
+        lib.makeBinPath [
+          coreutils
+          gnused
+          gnugrep
+        ]
+      }
+    chmod +x $out/lib/cups/filter/brother_lpdwrapper_hl3140cw
 
     wrapProgram $out/opt/brother/Printers/hl3140cw/cupswrapper/cupswrapperhl3140cw \
       --prefix PATH ":" ${
