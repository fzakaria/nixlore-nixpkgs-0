From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] dcp375cw-cupswrapper: migrate to by-name, switch to autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:28 +0000
Message-ID: <500886.patch.026a61f7e9b6@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/026a61f7e9b6ab8314ef102db4275e686efceb77
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../dc/dcp375cw-cupswrapper/package.nix       |  55 ++++++++
 .../cups/drivers/brother/dcp375cw/default.nix | 127 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 55 insertions(+), 129 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcp375cw-cupswrapper/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/brother/dcp375cw/default.nix

diff --git a/pkgs/by-name/dc/dcp375cw-cupswrapper/package.nix b/pkgs/by-name/dc/dcp375cw-cupswrapper/package.nix
new file mode 100644
index 000000000000..5dac16783b23
--- /dev/null
+++ b/pkgs/by-name/dc/dcp375cw-cupswrapper/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "dcp375cw-cupswrapper";
+  version = "1.1.3";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf005429/dcp375cwcupswrapper-${finalAttrs.version}-1.i386.deb";
+    sha256 = "9a255728b595d2667b2caf9d0d332b677e1a6829a3ec1ed6d4e900a44069cf2d";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.makeWrapper
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.a2ps
+    pkgsi686Linux.gawk
+  ];
+
+  unpackPhase = "dpkg-deb -x $src $out";
+
+  installPhase = ''
+    for f in $out/opt/brother/Printers/dcp375cw/cupswrapper/cupswrapperdcp375cw; do
+      wrapProgram $f --prefix PATH : ${
+        lib.makeBinPath [
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.ghostscript
+          pkgsi686Linux.gnugrep
+          pkgsi686Linux.gnused
+        ]
+      }
+    done
+
+    mkdir -p $out/share/cups/model
+    ln -s $out/opt/brother/Printers/dcp375cw/cupswrapper/brother_dcp375cw_printer_en.ppd $out/share/cups/model/
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother dcp375cw printer CUPS wrapper driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=dcp375cw_all&os=128";
+    maintainers = with lib.maintainers; [ marcovergueira ];
+  };
+})
diff --git a/pkgs/misc/cups/drivers/brother/dcp375cw/default.nix b/pkgs/misc/cups/drivers/brother/dcp375cw/default.nix
deleted file mode 100644
index d9394bf6e217..000000000000
--- a/pkgs/misc/cups/drivers/brother/dcp375cw/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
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
-  gnugrep,
-  which,
-  gawk,
-}:
-
-let
-  version = "1.1.3";
-  model = "dcp375cw";
-in
-{
-  driver = stdenv.mkDerivation {
-    pname = "${model}-lpr";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://download.brother.com/welcome/dlf005427/dcp375cwlpr-${version}-1.i386.deb";
-      sha256 = "6daf0144b5802ea8da394ca14db0e6f0200d4049545649283791f899b7f7bd26";
-    };
-
-    nativeBuildInputs = [
-      dpkg
-      makeWrapper
-    ];
-    buildInputs = [
-      cups
-      ghostscript
-      a2ps
-      gawk
-    ];
-    unpackPhase = "dpkg-deb -x $src $out";
-
-    installPhase = ''
-      substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter${model} \
-      --replace /opt "$out/opt"
-
-      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
-      $out/opt/brother/Printers/${model}/lpd/br${model}filter
-
-      mkdir -p $out/lib/cups/filter/
-      ln -s $out/opt/brother/Printers/${model}/lpd/filter${model} $out/lib/cups/filter/brlpdwrapper${model}
-
-      wrapProgram $out/opt/brother/Printers/${model}/lpd/filter${model} \
-        --prefix PATH ":" ${
-          lib.makeBinPath [
-            gawk
-            ghostscript
-            a2ps
-            file
-            gnused
-            gnugrep
-            coreutils
-            which
-          ]
-        }
-    '';
-
-    meta = {
-      homepage = "http://www.brother.com/";
-      description = "Brother ${model} printer driver";
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      license = lib.licenses.unfree;
-      platforms = lib.platforms.linux;
-      downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_all&os=128";
-      maintainers = with lib.maintainers; [ marcovergueira ];
-    };
-  };
-
-  cupswrapper = stdenv.mkDerivation {
-    pname = "${model}-cupswrapper";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://download.brother.com/welcome/dlf005429/dcp375cwcupswrapper-${version}-1.i386.deb";
-      sha256 = "9a255728b595d2667b2caf9d0d332b677e1a6829a3ec1ed6d4e900a44069cf2d";
-    };
-
-    nativeBuildInputs = [
-      dpkg
-      makeWrapper
-    ];
-    buildInputs = [
-      cups
-      ghostscript
-      a2ps
-      gawk
-    ];
-    unpackPhase = "dpkg-deb -x $src $out";
-
-    installPhase = ''
-      for f in $out/opt/brother/Printers/${model}/cupswrapper/cupswrapper${model}; do
-        wrapProgram $f --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            ghostscript
-            gnugrep
-            gnused
-          ]
-        }
-      done
-
-      mkdir -p $out/share/cups/model
-      ln -s $out/opt/brother/Printers/${model}/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model/
-    '';
-
-    meta = {
-      homepage = "http://www.brother.com/";
-      description = "Brother ${model} printer CUPS wrapper driver";
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      license = lib.licenses.unfree;
-      platforms = lib.platforms.linux;
-      downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_all&os=128";
-      maintainers = with lib.maintainers; [ marcovergueira ];
-    };
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8703704f16f4..b106db46bd00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11111,8 +11111,6 @@ with pkgs;
     withNonfreeDb = true;
   };
 
-  dcp375cw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp375cw { }).cupswrapper;
-
   dcp9020cdwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).driver;
 
   dcp9020cdw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).cupswrapper;
