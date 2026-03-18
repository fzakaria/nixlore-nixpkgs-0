From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/24] cups-brother-hll2340dw: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:43 +0000
Message-ID: <500886.patch.1f07e930903c@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/1f07e930903ca6953ef5a36def731aed0cbd0a24
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../cu/cups-brother-hll2340dw/package.nix     |  93 ++++++++++++++++
 pkgs/misc/cups/drivers/hll2340dw/default.nix  | 105 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 93 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups-brother-hll2340dw/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/hll2340dw/default.nix

diff --git a/pkgs/by-name/cu/cups-brother-hll2340dw/package.nix b/pkgs/by-name/cu/cups-brother-hll2340dw/package.nix
new file mode 100644
index 000000000000..85dde5d55236
--- /dev/null
+++ b/pkgs/by-name/cu/cups-brother-hll2340dw/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+let
+  version = "3.2.0-1";
+  lprdeb = fetchurl {
+    url = "https://download.brother.com/welcome/dlf101912/hll2340dlpr-${version}.i386.deb";
+    sha256 = "c0ae98b49b462cd8fbef445550f2177ce9d8bf627c904e182daa8cbaf8781e50";
+  };
+
+  cupsdeb = fetchurl {
+    url = "https://download.brother.com/welcome/dlf101913/hll2340dcupswrapper-${version}.i386.deb";
+    sha256 = "8aa24a6a825e3a4d5b51778cb46fe63032ec5a731ace22f9ef2b0ffcc2033cc9";
+  };
+
+in
+pkgsi686Linux.stdenv.mkDerivation {
+  pname = "cups-brother-hll2340dw";
+  inherit version;
+
+  nativeBuildInputs = [
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.autoPatchelfHook
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.a2ps
+    pkgsi686Linux.perl
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out
+    dpkg-deb -x ${cupsdeb} $out
+    dpkg-deb -x ${lprdeb} $out
+
+    substituteInPlace $out/opt/brother/Printers/HLL2340D/lpd/filter_HLL2340D \
+      --replace-fail /usr/bin/perl ${pkgsi686Linux.perl}/bin/perl \
+      --replace-fail "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/HLL2340D/\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"HLL2340D\"; #"
+
+    for f in \
+      $out/opt/brother/Printers/HLL2340D/cupswrapper/brother_lpdwrapper_HLL2340D \
+      $out/opt/brother/Printers/HLL2340D/cupswrapper/paperconfigml1 \
+    ; do
+      wrapProgram $f \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            pkgsi686Linux.coreutils
+            pkgsi686Linux.ghostscript
+            pkgsi686Linux.gnugrep
+            pkgsi686Linux.gnused
+          ]
+        }
+    done
+
+    mkdir -p $out/lib/cups/filter/
+    ln -s $out/opt/brother/Printers/HLL2340D/lpd/filter_HLL2340D $out/lib/cups/filter/brother_lpdwrapper_HLL2340D
+
+    mkdir -p $out/share/cups/model
+    ln -s $out/opt/brother/Printers/HLL2340D/cupswrapper/brother-HLL2340D-cups-en.ppd $out/share/cups/model/
+
+    wrapProgram $out/opt/brother/Printers/HLL2340D/lpd/filter_HLL2340D \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          pkgsi686Linux.ghostscript
+          pkgsi686Linux.a2ps
+          pkgsi686Linux.file
+          pkgsi686Linux.gnused
+          pkgsi686Linux.gnugrep
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.which
+        ]
+      }
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother hl-l2340dw printer driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=es&prod=hll2340dw_us_eu_as&os=128&flang=English";
+    maintainers = [ lib.maintainers.qknight ];
+  };
+}
diff --git a/pkgs/misc/cups/drivers/hll2340dw/default.nix b/pkgs/misc/cups/drivers/hll2340dw/default.nix
deleted file mode 100644
index adb9db434d98..000000000000
--- a/pkgs/misc/cups/drivers/hll2340dw/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cups,
-  dpkg,
-  gnused,
-  makeWrapper,
-  ghostscript,
-  file,
-  a2ps,
-  coreutils,
-  perl,
-  gnugrep,
-  which,
-}:
-
-let
-  version = "3.2.0-1";
-  lprdeb = fetchurl {
-    url = "https://download.brother.com/welcome/dlf101912/hll2340dlpr-${version}.i386.deb";
-    sha256 = "c0ae98b49b462cd8fbef445550f2177ce9d8bf627c904e182daa8cbaf8781e50";
-  };
-
-  cupsdeb = fetchurl {
-    url = "https://download.brother.com/welcome/dlf101913/hll2340dcupswrapper-${version}.i386.deb";
-    sha256 = "8aa24a6a825e3a4d5b51778cb46fe63032ec5a731ace22f9ef2b0ffcc2033cc9";
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "cups-brother-hll2340dw";
-  inherit version;
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    cups
-    ghostscript
-    dpkg
-    a2ps
-  ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out
-    dpkg-deb -x ${cupsdeb} $out
-    dpkg-deb -x ${lprdeb} $out
-
-    substituteInPlace $out/opt/brother/Printers/HLL2340D/lpd/filter_HLL2340D \
-      --replace /opt "$out/opt" \
-      --replace /usr/bin/perl ${perl}/bin/perl \
-      --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/HLL2340D/\"; #" \
-      --replace "PRINTER =~" "PRINTER = \"HLL2340D\"; #"
-
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $out/opt/brother/Printers/HLL2340D/lpd/brprintconflsr3
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $out/opt/brother/Printers/HLL2340D/lpd/rawtobr3
-
-    for f in \
-      $out/opt/brother/Printers/HLL2340D/cupswrapper/brother_lpdwrapper_HLL2340D \
-      $out/opt/brother/Printers/HLL2340D/cupswrapper/paperconfigml1 \
-    ; do
-      wrapProgram $f \
-        --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            ghostscript
-            gnugrep
-            gnused
-          ]
-        }
-    done
-
-    mkdir -p $out/lib/cups/filter/
-    ln -s $out/opt/brother/Printers/HLL2340D/lpd/filter_HLL2340D $out/lib/cups/filter/brother_lpdwrapper_HLL2340D
-
-    mkdir -p $out/share/cups/model
-    ln -s $out/opt/brother/Printers/HLL2340D/cupswrapper/brother-HLL2340D-cups-en.ppd $out/share/cups/model/
-
-    wrapProgram $out/opt/brother/Printers/HLL2340D/lpd/filter_HLL2340D \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          ghostscript
-          a2ps
-          file
-          gnused
-          gnugrep
-          coreutils
-          which
-        ]
-      }
-  '';
-
-  meta = {
-    homepage = "http://www.brother.com/";
-    description = "Brother hl-l2340dw printer driver";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=us&lang=es&prod=hll2340dw_us_eu_as&os=128&flang=English";
-    maintainers = [ lib.maintainers.qknight ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5800aafc23b..dcef31132a1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11113,8 +11113,6 @@ with pkgs;
 
   dcpj785dw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcpj785dw { }).cupswrapper;
 
-  cups-brother-hll2340dw = pkgsi686Linux.callPackage ../misc/cups/drivers/hll2340dw { };
-
   cups-brother-hll3230cdw = pkgsi686Linux.callPackage ../misc/cups/drivers/hll3230cdw { };
 
   # this driver ships with pre-compiled 32-bit binary libraries
