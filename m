From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] mfcl3770cdwcupswrapper: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:32 +0000
Message-ID: <500886.patch.fb6484094113@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/fb648409411345bf21f54c3cc2902873cbaef8b0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../mf/mfcl3770cdwcupswrapper/package.nix     |  61 +++++++++
 .../drivers/brother/mfcl3770cdw/default.nix   | 116 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 61 insertions(+), 118 deletions(-)
 create mode 100644 pkgs/by-name/mf/mfcl3770cdwcupswrapper/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix

diff --git a/pkgs/by-name/mf/mfcl3770cdwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl3770cdwcupswrapper/package.nix
new file mode 100644
index 000000000000..3d379d5136ff
--- /dev/null
+++ b/pkgs/by-name/mf/mfcl3770cdwcupswrapper/package.nix
@@ -0,0 +1,61 @@
+{
+  fetchurl,
+  lib,
+  mfcl3770cdwlpr,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "mfcl3770cdwcupswrapper";
+  version = "1.0.2-0";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf103935/mfcl3770cdwpdrv-${finalAttrs.version}.i386.deb";
+    sha256 = "09fhbzhpjymhkwxqyxzv24b06ybmajr6872yp7pri39595mhrvay";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.autoPatchelfHook
+  ];
+
+  unpackPhase = "dpkg-deb -x $src $out";
+
+  installPhase = ''
+    basedir=${mfcl3770cdwlpr}/opt/brother/Printers/mfcl3770cdw
+    dir=$out/opt/brother/Printers/mfcl3770cdw
+
+    substituteInPlace $dir/cupswrapper/brother_lpdwrapper_mfcl3770cdw \
+      --replace-fail /usr/bin/perl ${pkgsi686Linux.perl}/bin/perl \
+      --replace-fail "basedir =~" "basedir = \"$basedir\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"mfcl3770cdw\"; #"
+
+    wrapProgram $dir/cupswrapper/brother_lpdwrapper_mfcl3770cdw \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.gnugrep
+          pkgsi686Linux.gnused
+        ]
+      }
+
+    mkdir -p $out/lib/cups/filter
+    mkdir -p $out/share/cups/model
+
+    ln -s $dir/cupswrapper/brother_lpdwrapper_mfcl3770cdw $out/lib/cups/filter/brother_lpdwrapper_mfcl3770cdw
+    ln -s $dir/cupswrapper/brother_mfcl3770cdw_printer_en.ppd $out/share/cups/model/brother_mfcl3770cdw_printer_en.ppd
+  '';
+
+  meta = {
+    description = "Brother MFCL3770CDW CUPS wrapper driver";
+    homepage = "http://www.brother.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.gpl2Plus;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = [ lib.maintainers.steveej ];
+  };
+})
diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
deleted file mode 100644
index a9f1900b1bc2..000000000000
--- a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  pkgsi686Linux,
-  stdenv,
-  fetchurl,
-  dpkg,
-  makeWrapper,
-  coreutils,
-  ghostscript,
-  gnugrep,
-  gnused,
-  which,
-  perl,
-  lib,
-}:
-
-let
-  model = "mfcl3770cdw";
-  version = "1.0.2-0";
-  src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf103935/${model}pdrv-${version}.i386.deb";
-    sha256 = "09fhbzhpjymhkwxqyxzv24b06ybmajr6872yp7pri39595mhrvay";
-  };
-  reldir = "opt/brother/Printers/${model}/";
-
-in
-rec {
-  driver = pkgsi686Linux.stdenv.mkDerivation {
-    inherit src version;
-    pname = "${model}drv";
-
-    nativeBuildInputs = [
-      dpkg
-      makeWrapper
-    ];
-
-    unpackPhase = "dpkg-deb -x $src $out";
-
-    installPhase = ''
-        dir="$out/${reldir}"
-        substituteInPlace $dir/lpd/filter_${model} \
-          --replace /usr/bin/perl ${perl}/bin/perl \
-          --replace "BR_PRT_PATH =~" "BR_PRT_PATH = \"$dir\"; #" \
-          --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
-        wrapProgram $dir/lpd/filter_${model} \
-          --prefix PATH : ${
-            lib.makeBinPath [
-              coreutils
-              ghostscript
-              gnugrep
-              gnused
-              which
-            ]
-          }
-      # need to use i686 glibc here, these are 32bit proprietary binaries
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        $dir/lpd/brmfcl3770cdwfilter
-    '';
-
-    meta = {
-      description = "Brother ${lib.strings.toUpper model} driver";
-      homepage = "http://www.brother.com/";
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      license = lib.licenses.unfree;
-      platforms = [
-        "x86_64-linux"
-        "i686-linux"
-      ];
-      maintainers = [ lib.maintainers.steveej ];
-    };
-  };
-
-  cupswrapper = stdenv.mkDerivation {
-    inherit version src;
-    pname = "${model}cupswrapper";
-
-    nativeBuildInputs = [
-      dpkg
-      makeWrapper
-    ];
-
-    unpackPhase = "dpkg-deb -x $src $out";
-
-    installPhase = ''
-      basedir=${driver}/${reldir}
-      dir=$out/${reldir}
-      substituteInPlace $dir/cupswrapper/brother_lpdwrapper_${model} \
-        --replace /usr/bin/perl ${perl}/bin/perl \
-        --replace "basedir =~" "basedir = \"$basedir\"; #" \
-        --replace "PRINTER =~" "PRINTER = \"${model}\"; #"
-      wrapProgram $dir/cupswrapper/brother_lpdwrapper_${model} \
-        --prefix PATH : ${
-          lib.makeBinPath [
-            coreutils
-            gnugrep
-            gnused
-          ]
-        }
-      mkdir -p $out/lib/cups/filter
-      mkdir -p $out/share/cups/model
-      ln $dir/cupswrapper/brother_lpdwrapper_${model} $out/lib/cups/filter
-      ln $dir/cupswrapper/brother_${model}_printer_en.ppd $out/share/cups/model
-    '';
-
-    meta = {
-      description = "Brother ${lib.strings.toUpper model} CUPS wrapper driver";
-      homepage = "http://www.brother.com/";
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      license = lib.licenses.gpl2Plus;
-      platforms = [
-        "x86_64-linux"
-        "i686-linux"
-      ];
-      maintainers = [ lib.maintainers.steveej ];
-    };
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9b42ff86818..a375f13056d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11383,8 +11383,6 @@ with pkgs;
 
   mfcl2700dnlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcl2700dnlpr { };
 
-  mfcl3770cdwcupswrapper = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).cupswrapper;
-
   samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
   samsung-unified-linux-driver = res.samsung-unified-linux-driver_4_01_17;
