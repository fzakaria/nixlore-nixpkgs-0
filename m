From: "J.A.J. Pater" <jajpater@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cups-kyodialog: move pypdf migration to patch file
Date: Fri, 03 Apr 2026 19:52:07 +0000
Message-ID: <506381.patch.f4cfde9593d1@nixpkgs.nixlore.dev>
In-Reply-To: <506381@nixpkgs.nixlore.dev>
References: <506381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506381/commits/f4cfde9593d16fe01099ee0401dadb805c9d986a
X-GitHub-Login: jajpater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-kyodialog/package.nix | 20 ++++-----
 pkgs/by-name/cu/cups-kyodialog/pypdf.patch | 50 ++++++++++++++++++++++
 2 files changed, 58 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups-kyodialog/pypdf.patch

diff --git a/pkgs/by-name/cu/cups-kyodialog/package.nix b/pkgs/by-name/cu/cups-kyodialog/package.nix
index 706a837966ff..082220404c0c 100644
--- a/pkgs/by-name/cu/cups-kyodialog/package.nix
+++ b/pkgs/by-name/cu/cups-kyodialog/package.nix
@@ -67,6 +67,10 @@ stdenv.mkDerivation rec {
       ar p "$src/Debian/${region}/kyodialog_${platform}/kyodialog_${kyodialog_version}-0_${platform}.deb" data.tar.gz | tar -xz
     '';
 
+  patches = [
+    ./pypdf.patch
+  ];
+
   nativeBuildInputs = [
     autoPatchelfHook
     python3Packages.wrapPython
@@ -89,22 +93,14 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/cups/model
     mv ./usr/share/kyocera${kyodialog_version}/ppd${kyodialog_version} $out/share/cups/model/Kyocera
 
+    # patch Nix-specific config path before installing the filter
+    substituteInPlace ./usr/lib/cups/filter/kyofilter_pre_H \
+    --replace-fail 'CONFIG_DIR = "/usr/share/kyocera/"' 'CONFIG_DIR = "'"$out"'/share/kyocera/"'
+
     # remove absolute path prefixes to filters in ppd
     find $out -name "*.ppd" -exec sed -E -i "s:/usr/lib/cups/filter/::g" {} \;
-
-
     mkdir -p $out/lib/cups/
     mv ./usr/lib/cups/filter/ $out/lib/cups/
-    substituteInPlace $out/lib/cups/filter/kyofilter_pre_H \
-      --replace-fail 'from PyPDF3 import PdfFileWriter, PdfFileReader' 'from pypdf import PdfWriter, PdfReader' \
-      --replace-fail 'CONFIG_DIR = "/usr/share/kyocera/"' 'CONFIG_DIR = "'"$out"'/share/kyocera/"' \
-      --replace-fail 'PdfFileReader' 'PdfReader' \
-      --replace-fail 'PdfFileWriter()' 'PdfWriter()' \
-      --replace-fail 'base_pdf.getNumPages()' 'len(base_pdf.pages)' \
-      --replace-fail 'watermark_pdf.getPage(0)' 'watermark_pdf.pages[0]' \
-      --replace-fail 'base_pdf.getPage(p)' 'base_pdf.pages[p]' \
-      --replace-fail 'page.mergePage(watermark)' 'page.merge_page(watermark)' \
-      --replace-fail 'new_pdf.addPage(page)' 'new_pdf.add_page(page)'
     # for lib/cups/filter/kyofilter_pre_H
     wrapPythonProgramsIn $out/lib/cups/filter "$propagatedBuildInputs"
 
diff --git a/pkgs/by-name/cu/cups-kyodialog/pypdf.patch b/pkgs/by-name/cu/cups-kyodialog/pypdf.patch
new file mode 100644
index 000000000000..f7c06682b79c
--- /dev/null
+++ b/pkgs/by-name/cu/cups-kyodialog/pypdf.patch
@@ -0,0 +1,50 @@
+--- a/usr/lib/cups/filter/kyofilter_pre_H	2024-05-21 13:05:42.000000000 +0200
++++ b/usr/lib/cups/filter/kyofilter_pre_H	2026-04-05 10:41:59.608496326 +0200
+@@ -9,7 +9,7 @@
+ import tempfile
+ import time
+ import datetime
+-from PyPDF3 import PdfFileWriter, PdfFileReader
++from pypdf import PdfWriter, PdfReader
+ import re
+ import os
+ import ntpath
+@@ -247,7 +247,7 @@
+     fileout.write(kyo_in.read())
+     fileout.seek(0)
+     
+-    in_pdf = PdfFileReader(fileout)
++    in_pdf = PdfReader(fileout)
+ 
+     kyo_in.close()
+ 
+@@ -260,7 +260,7 @@
+     packet = BytesIO()
+     draw_watermark(packet, watermark_arguments)
+     packet.seek(0)
+-    watermark_pdf = PdfFileReader(packet)
++    watermark_pdf = PdfReader(packet)
+     return watermark_pdf
+ 
+ def get_base_watermark_position(page_size):
+@@ -453,14 +453,14 @@
+ 
+ def apply_watermark_to_pdf(base_pdf, watermark_pdf):
+     
+-    new_pdf = PdfFileWriter()
++    new_pdf = PdfWriter()
+     
+-    num_of_pages = base_pdf.getNumPages()
+-    watermark = watermark_pdf.getPage(0)
++    num_of_pages = len(base_pdf.pages)
++    watermark = watermark_pdf.pages[0]
+     for p in range(num_of_pages):
+-        page = base_pdf.getPage(p)
+-        page.mergePage(watermark)
+-        new_pdf.addPage(page)
++        page = base_pdf.pages[p]
++        page.merge_page(watermark)
++        new_pdf.add_page(page)
+ 
+     return new_pdf
+     
