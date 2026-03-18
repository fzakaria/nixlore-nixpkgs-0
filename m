From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] cups-brother-hl1110: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:39 +0000
Message-ID: <500886.patch.aa822a0b2013@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/aa822a0b201365daf846df3256fea4ca82cf8379
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../cu/cups-brother-hl1110/package.nix        | 111 +++++++++++++++++
 pkgs/misc/cups/drivers/hl1110/default.nix     | 117 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 111 insertions(+), 119 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups-brother-hl1110/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/hl1110/default.nix

diff --git a/pkgs/by-name/cu/cups-brother-hl1110/package.nix b/pkgs/by-name/cu/cups-brother-hl1110/package.nix
new file mode 100644
index 000000000000..fcdcaa2325ad
--- /dev/null
+++ b/pkgs/by-name/cu/cups-brother-hl1110/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+let
+  version = "3.0.1-1";
+  cupsdeb = fetchurl {
+    url = "http://download.brother.com/welcome/dlf100421/hl1110cupswrapper-${version}.i386.deb";
+    sha256 = "a87880f4ece764a724411b5b24d15d1b912f6ffc6ecbfd9fac4cd5eda13d2eb7";
+  };
+  srcdir = "hl1110cupswrapper-GPL_src-${version}";
+  cupssrc = fetchurl {
+    url = "http://download.brother.com/welcome/dlf100422/${srcdir}.tar.gz";
+    sha256 = "be1dce6a4608cb253b0b382db30bf5885da46b010e8eb595b15c435e2487761c";
+  };
+  lprdeb = fetchurl {
+    url = "http://download.brother.com/welcome/dlf100419/hl1110lpr-${version}.i386.deb";
+    sha256 = "5af241782a0d500d7f47e06ea43d61127f4019b5b1c6e68b4c1cb4521a742c22";
+  };
+in
+pkgsi686Linux.stdenv.mkDerivation {
+  pname = "cups-brother-hl1110";
+  inherit version;
+
+  srcs = [
+    lprdeb
+    cupssrc
+    cupsdeb
+  ];
+
+  nativeBuildInputs = [
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.autoPatchelfHook
+    pkgsi686Linux.dpkg
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.a2ps
+  ];
+
+  unpackPhase = ''
+    tar -xvf ${cupssrc}
+  '';
+
+  buildPhase = ''
+    gcc -Wall ${srcdir}/brcupsconfig/brcupsconfig.c -o brcupsconfig4
+  '';
+
+  installPhase = ''
+    # install lpr
+    dpkg-deb -x ${lprdeb} $out
+
+    substituteInPlace $out/opt/brother/Printers/HL1110/lpd/filter_HL1110 \
+    --replace-fail /opt "$out/opt"
+
+    sed -i '/GHOST_SCRIPT=/c\GHOST_SCRIPT=gs' $out/opt/brother/Printers/HL1110/lpd/psconvert2
+
+    wrapProgram $out/opt/brother/Printers/HL1110/lpd/psconvert2 \
+    --prefix PATH ":" ${
+      lib.makeBinPath [
+        pkgsi686Linux.gnused
+        pkgsi686Linux.coreutils
+        pkgsi686Linux.gawk
+      ]
+    }
+
+    wrapProgram $out/opt/brother/Printers/HL1110/lpd/filter_HL1110 \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          pkgsi686Linux.ghostscript
+          pkgsi686Linux.a2ps
+          pkgsi686Linux.file
+          pkgsi686Linux.gnused
+          pkgsi686Linux.coreutils
+        ]
+      }
+
+    # install cups
+    dpkg-deb -x ${cupsdeb} $out
+
+    substituteInPlace $out/opt/brother/Printers/HL1110/cupswrapper/brother_lpdwrapper_HL1110 --replace-fail /opt "$out/opt"
+
+    mkdir -p $out/lib/cups/filter
+    ln -s $out/opt/brother/Printers/HL1110/cupswrapper/brother_lpdwrapper_HL1110 $out/lib/cups/filter/brother_lpdwrapper_HL1110
+    ln -s $out/opt/brother/Printers/HL1110/cupswrapper/brother-HL1110-cups-en.ppd $out/lib/cups/filter/brother-HL1110-cups-en.ppd
+    cp brcupsconfig4 $out/opt/brother/Printers/HL1110/cupswrapper/
+    ln -s $out/opt/brother/Printers/HL1110/cupswrapper/brcupsconfig4 $out/lib/cups/filter/brcupsconfig4
+
+    wrapProgram $out/opt/brother/Printers/HL1110/cupswrapper/brother_lpdwrapper_HL1110 \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          pkgsi686Linux.gnused
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.gawk
+        ]
+      }
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother HL1110 printer driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage = "http://support.brother.com/g/b/downloadlist.aspx?c=eu_ot&lang=en&prod=hl1110_us_eu_as&os=128#SelectLanguageType-561_0_1";
+  };
+}
diff --git a/pkgs/misc/cups/drivers/hl1110/default.nix b/pkgs/misc/cups/drivers/hl1110/default.nix
deleted file mode 100644
index 9900ad498171..000000000000
--- a/pkgs/misc/cups/drivers/hl1110/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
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
-  gawk,
-}:
-
-let
-  version = "3.0.1-1";
-  cupsdeb = fetchurl {
-    url = "http://download.brother.com/welcome/dlf100421/hl1110cupswrapper-${version}.i386.deb";
-    sha256 = "a87880f4ece764a724411b5b24d15d1b912f6ffc6ecbfd9fac4cd5eda13d2eb7";
-  };
-  srcdir = "hl1110cupswrapper-GPL_src-${version}";
-  cupssrc = fetchurl {
-    url = "http://download.brother.com/welcome/dlf100422/${srcdir}.tar.gz";
-    sha256 = "be1dce6a4608cb253b0b382db30bf5885da46b010e8eb595b15c435e2487761c";
-  };
-  lprdeb = fetchurl {
-    url = "http://download.brother.com/welcome/dlf100419/hl1110lpr-${version}.i386.deb";
-    sha256 = "5af241782a0d500d7f47e06ea43d61127f4019b5b1c6e68b4c1cb4521a742c22";
-  };
-in
-stdenv.mkDerivation {
-  pname = "cups-brother-hl1110";
-  inherit version;
-
-  srcs = [
-    lprdeb
-    cupssrc
-    cupsdeb
-  ];
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    cups
-    ghostscript
-    dpkg
-    a2ps
-  ];
-  unpackPhase = ''
-    tar -xvf ${cupssrc}
-  '';
-  buildPhase = ''
-    gcc -Wall ${srcdir}/brcupsconfig/brcupsconfig.c -o brcupsconfig4
-  '';
-  installPhase = ''
-    # install lpr
-    dpkg-deb -x ${lprdeb} $out
-
-    substituteInPlace $out/opt/brother/Printers/HL1110/lpd/filter_HL1110 \
-    --replace /opt "$out/opt" \
-
-    sed -i '/GHOST_SCRIPT=/c\GHOST_SCRIPT=gs' $out/opt/brother/Printers/HL1110/lpd/psconvert2
-
-    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/opt/brother/Printers/HL1110/lpd/brprintconflsr3
-    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/opt/brother/Printers/HL1110/lpd/rawtobr3
-    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/opt/brother/Printers/HL1110/inf/braddprinter
-
-    wrapProgram $out/opt/brother/Printers/HL1110/lpd/psconvert2 \
-    --prefix PATH ":" ${
-      lib.makeBinPath [
-        gnused
-        coreutils
-        gawk
-      ]
-    }
-
-    wrapProgram $out/opt/brother/Printers/HL1110/lpd/filter_HL1110 \
-    --prefix PATH ":" ${
-      lib.makeBinPath [
-        ghostscript
-        a2ps
-        file
-        gnused
-        coreutils
-      ]
-    }
-
-
-    dpkg-deb -x ${cupsdeb} $out
-
-    substituteInPlace $out/opt/brother/Printers/HL1110/cupswrapper/brother_lpdwrapper_HL1110 --replace /opt "$out/opt"
-
-    mkdir -p $out/lib/cups/filter
-    ln -s $out/opt/brother/Printers/HL1110/cupswrapper/brother_lpdwrapper_HL1110 $out/lib/cups/filter/brother_lpdwrapper_HL1110
-    ln -s $out/opt/brother/Printers/HL1110/cupswrapper/brother-HL1110-cups-en.ppd $out/lib/cups/filter/brother-HL1110-cups-en.ppd
-    cp brcupsconfig4 $out/opt/brother/Printers/HL1110/cupswrapper/
-    ln -s $out/opt/brother/Printers/HL1110/cupswrapper/brcupsconfig4 $out/lib/cups/filter/brcupsconfig4
-
-    wrapProgram $out/opt/brother/Printers/HL1110/cupswrapper/brother_lpdwrapper_HL1110 \
-    --prefix PATH ":" ${
-      lib.makeBinPath [
-        gnused
-        coreutils
-        gawk
-      ]
-    }
-
-  '';
-
-  meta = {
-    homepage = "http://www.brother.com/";
-    description = "Brother HL1110 printer driver";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    downloadPage = "http://support.brother.com/g/b/downloadlist.aspx?c=eu_ot&lang=en&prod=hl1110_us_eu_as&os=128#SelectLanguageType-561_0_1";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8fffa0500964..6d56546c2cc4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11113,8 +11113,6 @@ with pkgs;
 
   dcpj785dw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcpj785dw { }).cupswrapper;
 
-  cups-brother-hl1110 = pkgsi686Linux.callPackage ../misc/cups/drivers/hl1110 { };
-
   cups-brother-hl1210w = pkgsi686Linux.callPackage ../misc/cups/drivers/hl1210w { };
 
   cups-brother-hl2260d = pkgsi686Linux.callPackage ../misc/cups/drivers/hl2260d { };
