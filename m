From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] cups-brother-hl2260d: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:41 +0000
Message-ID: <500886.patch.5a78d5abd4b4@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/5a78d5abd4b4efc13d3fed3fa8fc5018d69da09c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../cu/cups-brother-hl2260d/package.nix       | 107 +++++++++++++++
 pkgs/misc/cups/drivers/hl2260d/default.nix    | 122 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 107 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups-brother-hl2260d/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/hl2260d/default.nix

diff --git a/pkgs/by-name/cu/cups-brother-hl2260d/package.nix b/pkgs/by-name/cu/cups-brother-hl2260d/package.nix
new file mode 100644
index 000000000000..49f3eb54feb0
--- /dev/null
+++ b/pkgs/by-name/cu/cups-brother-hl2260d/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  fetchurl,
+  debugLvl ? "0",
+  pkgsi686Linux,
+}:
+
+let
+  version = "3.2.0-1";
+  lprdeb = fetchurl {
+    url = "https://download.brother.com/welcome/dlf102692/hl2260dlpr-${version}.i386.deb";
+    hash = "sha256-R+cM2SKc/MP6keo3PUrKXPC6a2dEQQdBunrpNtAHlH0=";
+  };
+
+  cupsdeb = fetchurl {
+    url = "https://download.brother.com/welcome/dlf102693/hl2260dcupswrapper-${version}.i386.deb";
+    hash = "sha256-k6+ulZVoFTpEY6WJ9TO9Rzp2c4dwPqL3NY5/XYJpvOc=";
+  };
+in
+pkgsi686Linux.stdenv.mkDerivation {
+  pname = "cups-brother-hl2260d";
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
+    pkgsi686Linux.perl
+  ];
+
+  dontBuild = true;
+
+  unpackPhase = ''
+    mkdir -p $out
+    dpkg-deb -x ${cupsdeb} $out
+    dpkg-deb -x ${lprdeb} $out
+  '';
+
+  patchPhase = ''
+    # Patch lpr
+    INFDIR=$out/opt/brother/Printers/HL2260D/inf
+    LPDDIR=$out/opt/brother/Printers/HL2260D/lpd
+
+    substituteInPlace $LPDDIR/filter_HL2260D \
+      --replace-fail "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/HL2260D\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"HL2260D\"; #"
+
+    # Patch cupswrapper
+    WRAPPER=$out/opt/brother/Printers/HL2260D/cupswrapper/brother_lpdwrapper_HL2260D
+    PAPER_CFG=$out/opt/brother/Printers/HL2260D/cupswrapper/paperconfigml1
+
+    substituteInPlace $WRAPPER \
+      --replace-fail "basedir =~" "basedir = \"$out/opt/brother/Printers/HL2260D\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"HL2260D\"; #" \
+      --replace-fail "\$DEBUG=0;" "\$DEBUG=${debugLvl};"
+    substituteInPlace $WRAPPER \
+      --replace-fail "\`cp " "\`cp -p " \
+      --replace-fail "\$TEMPRC\`" "\$TEMPRC; chmod a+rw \$TEMPRC\`" \
+      --replace-fail "\`mv " "\`cp -p "
+    # This config script make this assumption that the *.ppd are found in a global location `/etc/cups/ppd`.
+    substituteInPlace $PAPER_CFG \
+      --replace-fail "/etc/cups/ppd" "$out/share/cups/model"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/cups/model
+    ln -s $out/opt/brother/Printers/HL2260D/cupswrapper/brother-HL2260D-cups-en.ppd $out/share/cups/model
+
+    mkdir -p $out/lib/cups/filter/
+    makeWrapper \
+      $out/opt/brother/Printers/HL2260D/cupswrapper/brother_lpdwrapper_HL2260D \
+      $out/lib/cups/filter/brother_lpdwrapper_HL2260D \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.gnugrep
+          pkgsi686Linux.gnused
+        ]
+      }
+
+    wrapProgram $out/opt/brother/Printers/HL2260D/lpd/filter_HL2260D \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          pkgsi686Linux.ghostscript
+          pkgsi686Linux.which
+        ]
+      }
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother HL-2260D printer driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    downloadPage = "https://support.brother.com/g/b/downloadtop.aspx?c=cn_ot&lang=en&prod=hl2260d_cn";
+    maintainers = with lib.maintainers; [ u2x1 ];
+  };
+}
diff --git a/pkgs/misc/cups/drivers/hl2260d/default.nix b/pkgs/misc/cups/drivers/hl2260d/default.nix
deleted file mode 100644
index 7b7b5928550d..000000000000
--- a/pkgs/misc/cups/drivers/hl2260d/default.nix
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cups,
-  dpkg,
-  gnused,
-  makeWrapper,
-  ghostscript,
-  coreutils,
-  perl,
-  gnugrep,
-  which,
-  debugLvl ? "0",
-}:
-
-let
-  version = "3.2.0-1";
-  lprdeb = fetchurl {
-    url = "https://download.brother.com/welcome/dlf102692/hl2260dlpr-${version}.i386.deb";
-    hash = "sha256-R+cM2SKc/MP6keo3PUrKXPC6a2dEQQdBunrpNtAHlH0=";
-  };
-
-  cupsdeb = fetchurl {
-    url = "https://download.brother.com/welcome/dlf102693/hl2260dcupswrapper-${version}.i386.deb";
-    hash = "sha256-k6+ulZVoFTpEY6WJ9TO9Rzp2c4dwPqL3NY5/XYJpvOc=";
-  };
-in
-stdenv.mkDerivation {
-  pname = "cups-brother-hl2260d";
-  inherit version;
-
-  nativeBuildInputs = [
-    makeWrapper
-    dpkg
-  ];
-  buildInputs = [
-    cups
-    ghostscript
-    perl
-  ];
-
-  dontPatchELF = true;
-  dontBuild = true;
-
-  unpackPhase = ''
-    mkdir -p $out
-    dpkg-deb -x ${cupsdeb} $out
-    dpkg-deb -x ${lprdeb} $out
-  '';
-
-  patchPhase = ''
-    # Patch lpr
-    INFDIR=$out/opt/brother/Printers/HL2260D/inf
-    LPDDIR=$out/opt/brother/Printers/HL2260D/lpd
-
-    substituteInPlace $LPDDIR/filter_HL2260D \
-      --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/HL2260D\"; #" \
-      --replace "PRINTER =~" "PRINTER = \"HL2260D\"; #"
-
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $INFDIR/braddprinter
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $LPDDIR/brprintconflsr3
-    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $LPDDIR/rawtobr3
-
-    # Patch cupswrapper
-    WRAPPER=$out/opt/brother/Printers/HL2260D/cupswrapper/brother_lpdwrapper_HL2260D
-    PAPER_CFG=$out/opt/brother/Printers/HL2260D/cupswrapper/paperconfigml1
-
-    substituteInPlace $WRAPPER \
-      --replace "basedir =~" "basedir = \"$out/opt/brother/Printers/HL2260D\"; #" \
-      --replace "PRINTER =~" "PRINTER = \"HL2260D\"; #" \
-      --replace "\$DEBUG=0;" "\$DEBUG=${debugLvl};"
-    substituteInPlace $WRAPPER \
-      --replace "\`cp " "\`cp -p " \
-      --replace "\$TEMPRC\`" "\$TEMPRC; chmod a+rw \$TEMPRC\`" \
-      --replace "\`mv " "\`cp -p "
-    # This config script make this assumption that the *.ppd are found in a global location `/etc/cups/ppd`.
-    substituteInPlace $PAPER_CFG \
-      --replace "/etc/cups/ppd" "$out/share/cups/model"
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/cups/model
-    ln -s $out/opt/brother/Printers/HL2260D/cupswrapper/brother-HL2260D-cups-en.ppd $out/share/cups/model
-
-    mkdir -p $out/lib/cups/filter/
-    makeWrapper \
-      $out/opt/brother/Printers/HL2260D/cupswrapper/brother_lpdwrapper_HL2260D \
-      $out/lib/cups/filter/brother_lpdwrapper_HL2260D \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          gnugrep
-          gnused
-        ]
-      }
-
-    wrapProgram $out/opt/brother/Printers/HL2260D/lpd/filter_HL2260D \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          ghostscript
-          which
-        ]
-      }
-  '';
-
-  meta = {
-    homepage = "http://www.brother.com/";
-    description = "Brother HL-2260D printer driver";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    downloadPage = "https://support.brother.com/g/b/downloadtop.aspx?c=cn_ot&lang=en&prod=hl2260d_cn";
-    maintainers = with lib.maintainers; [ u2x1 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68364b6063f9..53738193d825 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11113,8 +11113,6 @@ with pkgs;
 
   dcpj785dw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcpj785dw { }).cupswrapper;
 
-  cups-brother-hl2260d = pkgsi686Linux.callPackage ../misc/cups/drivers/hl2260d { };
-
   cups-brother-hl3140cw = pkgsi686Linux.callPackage ../misc/cups/drivers/hl3140cw { };
 
   cups-brother-hll2340dw = pkgsi686Linux.callPackage ../misc/cups/drivers/hll2340dw { };
