From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] mfcj470dwlpr: migrate to by-name
Date: Wed, 18 Mar 2026 01:21:33 +0000
Message-ID: <500886.patch.4c1e1efb90ee@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/4c1e1efb90eefc996a816ae4c9e7286b69f4b2c2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mf/mfcj470dwlpr/package.nix      | 70 +++++++++++++++++
 .../cups/drivers/mfcj470dwlpr/default.nix     | 78 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/mf/mfcj470dwlpr/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix

diff --git a/pkgs/by-name/mf/mfcj470dwlpr/package.nix b/pkgs/by-name/mf/mfcj470dwlpr/package.nix
new file mode 100644
index 000000000000..eca0f92ee829
--- /dev/null
+++ b/pkgs/by-name/mf/mfcj470dwlpr/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation rec {
+  pname = "mfcj470dw-cupswrapper";
+  version = "3.0.0-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf006843/mfcj470dwlpr-${version}.i386.deb";
+    sha256 = "7202dd895d38d50bb767080f2995ed350eed99bc2b7871452c3c915c8eefc30a";
+  };
+
+  nativeBuildInputs = [ pkgsi686Linux.makeWrapper ];
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.a2ps
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    dpkg-deb -x $src $out
+
+    substituteInPlace $out/opt/brother/Printers/mfcj470dw/lpd/filtermfcj470dw \
+    --replace /opt "$out/opt" \
+
+    sed -i '/GHOST_SCRIPT=/c\GHOST_SCRIPT=gs' $out/opt/brother/Printers/mfcj470dw/lpd/psconvertij2
+
+    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/opt/brother/Printers/mfcj470dw/lpd/brmfcj470dwfilter
+
+    mkdir -p $out/lib/cups/filter/
+    ln -s $out/opt/brother/Printers/mfcj470dw/lpd/filtermfcj470dw $out/lib/cups/filter/brother_lpdwrapper_mfcj470dw
+
+    wrapProgram $out/opt/brother/Printers/mfcj470dw/lpd/psconvertij2 \
+    --prefix PATH ":" ${
+      lib.makeBinPath [
+        pkgsi686Linux.gnused
+        pkgsi686Linux.coreutils
+        pkgsi686Linux.gawk
+      ]
+    }
+
+    wrapProgram $out/opt/brother/Printers/mfcj470dw/lpd/filtermfcj470dw \
+    --prefix PATH ":" ${
+      lib.makeBinPath [
+        pkgsi686Linux.ghostscript
+        pkgsi686Linux.a2ps
+        pkgsi686Linux.file
+        pkgsi686Linux.gnused
+        pkgsi686Linux.coreutils
+      ]
+    }
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother MFC-J470DW LPR driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage = "http://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj470dw_us_eu_as&os=128";
+    maintainers = [ lib.maintainers.yochai ];
+  };
+}
diff --git a/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix
deleted file mode 100644
index b865e9adb2c1..000000000000
--- a/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cups,
-  dpkg,
-  ghostscript,
-  a2ps,
-  coreutils,
-  gnused,
-  gawk,
-  file,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mfcj470dw-cupswrapper";
-  version = "3.0.0-1";
-
-  src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006843/mfcj470dwlpr-${version}.i386.deb";
-    sha256 = "7202dd895d38d50bb767080f2995ed350eed99bc2b7871452c3c915c8eefc30a";
-  };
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
-    dpkg-deb -x $src $out
-
-    substituteInPlace $out/opt/brother/Printers/mfcj470dw/lpd/filtermfcj470dw \
-    --replace /opt "$out/opt" \
-
-    sed -i '/GHOST_SCRIPT=/c\GHOST_SCRIPT=gs' $out/opt/brother/Printers/mfcj470dw/lpd/psconvertij2
-
-    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $out/opt/brother/Printers/mfcj470dw/lpd/brmfcj470dwfilter
-
-    mkdir -p $out/lib/cups/filter/
-    ln -s $out/opt/brother/Printers/mfcj470dw/lpd/filtermfcj470dw $out/lib/cups/filter/brother_lpdwrapper_mfcj470dw
-
-    wrapProgram $out/opt/brother/Printers/mfcj470dw/lpd/psconvertij2 \
-    --prefix PATH ":" ${
-      lib.makeBinPath [
-        gnused
-        coreutils
-        gawk
-      ]
-    }
-
-    wrapProgram $out/opt/brother/Printers/mfcj470dw/lpd/filtermfcj470dw \
-    --prefix PATH ":" ${
-      lib.makeBinPath [
-        ghostscript
-        a2ps
-        file
-        gnused
-        coreutils
-      ]
-    }
-  '';
-
-  meta = {
-    homepage = "http://www.brother.com/";
-    description = "Brother MFC-J470DW LPR driver";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    downloadPage = "http://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj470dw_us_eu_as&os=128";
-    maintainers = [ lib.maintainers.yochai ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a375f13056d9..575f120b718c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11377,8 +11377,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  mfcj470dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj470dwlpr { };
-
   mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
 
   mfcl2700dnlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcl2700dnlpr { };
