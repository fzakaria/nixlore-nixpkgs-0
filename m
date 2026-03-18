From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] dcp9020cdw-cupswrapper: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:30 +0000
Message-ID: <500886.patch.7e649a180186@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/7e649a1801863ff30db7969c377d93a07959695e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../dc/dcp9020cdw-cupswrapper/package.nix     |  53 ++++++++
 .../drivers/brother/dcp9020cdw/default.nix    | 127 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 53 insertions(+), 129 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcp9020cdw-cupswrapper/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix

diff --git a/pkgs/by-name/dc/dcp9020cdw-cupswrapper/package.nix b/pkgs/by-name/dc/dcp9020cdw-cupswrapper/package.nix
new file mode 100644
index 000000000000..4229c89b82d9
--- /dev/null
+++ b/pkgs/by-name/dc/dcp9020cdw-cupswrapper/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "dcp9020cdw-cupswrapper";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf100443/dcp9020cdwcupswrapper-${finalAttrs.version}-1.i386.deb";
+    sha256 = "04yqm1qv9p4hgp1p6mqq4siygl4056s6flv6kqln8mvmcr8zaq1s";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.makeWrapper
+  ];
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.a2ps
+    pkgsi686Linux.gawk
+  ];
+  unpackPhase = "dpkg-deb -x $src $out";
+
+  installPhase = ''
+    for f in $out/opt/brother/Printers/dcp9020cdw/cupswrapper/cupswrapperdcp9020cdw; do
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
+    ln -s $out/opt/brother/Printers/dcp9020cdw/cupswrapper/brother_dcp9020cdw_printer_en.ppd $out/share/cups/model/
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother dcp9020cdw printer CUPS wrapper driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=dcp9020cdw_eu&os=128";
+    maintainers = with lib.maintainers; [ pshirshov ];
+  };
+})
diff --git a/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix b/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix
deleted file mode 100644
index 52e71502de48..000000000000
--- a/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix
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
-  version = "1.1.2";
-  model = "dcp9020cdw";
-in
-{
-  driver = stdenv.mkDerivation {
-    pname = "${model}-lpr";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://download.brother.com/welcome/dlf100441/dcp9020cdwlpr-${version}-1.i386.deb";
-      sha256 = "1z6nma489s0a0b0a8wyg38yxanz4k99dg29fyjs4jlprsvmwk56y";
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
-      ln -s $out/opt/brother/Printers/${model}/lpd/filter${model} $out/lib/cups/filter/brother_lpdwrapper_${model}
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
-      downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_eu&os=128";
-      maintainers = with lib.maintainers; [ pshirshov ];
-    };
-  };
-
-  cupswrapper = stdenv.mkDerivation {
-    pname = "${model}-cupswrapper";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://download.brother.com/welcome/dlf100443/dcp9020cdwcupswrapper-${version}-1.i386.deb";
-      sha256 = "04yqm1qv9p4hgp1p6mqq4siygl4056s6flv6kqln8mvmcr8zaq1s";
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
-      downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=${model}_eu&os=128";
-      maintainers = with lib.maintainers; [ pshirshov ];
-    };
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 751741c3f11c..9e3a6bf8fa2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11111,8 +11111,6 @@ with pkgs;
     withNonfreeDb = true;
   };
 
-  dcp9020cdw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).cupswrapper;
-
   dcpj785dw = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcpj785dw { }).driver;
 
   dcpj785dw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcpj785dw { }).cupswrapper;
