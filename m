From: =?utf-8?q?Michael_Hlav=C3=A1=C4=8Dek?= <michael.hlavacek@windy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cups-brother-dcpt720dw: init at 3.5.0-1
Date: Sun, 09 Nov 2025 20:17:54 +0000
Message-ID: <460141.patch.96524407a4a1@nixpkgs.nixlore.dev>
In-Reply-To: <460141@nixpkgs.nixlore.dev>
References: <460141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460141/commits/96524407a4a1269fc91b58442b2fad2f064ea9aa
X-GitHub-Login: mima-hlavacek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cu/cups-brother-dcpt720dw/package.nix     | 115 ++++++++++++++++++
 1 file changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix

diff --git a/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
new file mode 100644
index 000000000000..24268c81d7e8
--- /dev/null
+++ b/pkgs/by-name/cu/cups-brother-dcpt720dw/package.nix
@@ -0,0 +1,115 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  perl,
+  ghostscript,
+  coreutils,
+  gnugrep,
+  which,
+  file,
+  gnused,
+  dpkg,
+  makeBinaryWrapper,
+  libredirect,
+  debugLvl ? "0",
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cups-brother-dcpt720dw";
+  version = "3.5.0-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf105179/dcpt720dwpdrv-${finalAttrs.version}.i386.deb";
+    hash = "sha256-ToUFGnHxd6rnLdfhdDGzhvsgFJukEAVzlm79hmkSV3E=";
+  };
+
+  strictDeps = true;
+  buildInputs = [ perl ];
+  nativeBuildInputs = [
+    dpkg
+    makeBinaryWrapper
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    dpkg-deb -x $src $out
+
+    LPDDIR=$out/opt/brother/Printers/dcpt720dw/lpd
+    WRAPPER=$out/opt/brother/Printers/dcpt720dw/cupswrapper/brother_lpdwrapper_dcpt720dw
+
+    ln -s $LPDDIR/${stdenv.hostPlatform.linuxArch}/* $LPDDIR/
+
+    substituteInPlace $WRAPPER \
+      --replace-fail "PRINTER =~" "PRINTER = \"dcpt720dw\"; #" \
+      --replace-fail "basedir =~" "basedir = \"$out/opt/brother/Printers/dcpt720dw/\"; #" \
+      --replace-fail "lpdconf = " "lpdconf = \$lpddir.'/'.\$LPDCONFIGEXE.\$PRINTER; #" \
+      --replace-fail "\$DEBUG=0;" "\$DEBUG=${debugLvl};"
+
+    substituteInPlace $LPDDIR/filter_dcpt720dw \
+      --replace-fail "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/dcpt720dw/\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"dcpt720dw\"; #"
+
+    wrapProgram $WRAPPER \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          gnused
+        ]
+      }
+
+    wrapProgram $LPDDIR/filter_dcpt720dw \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          ghostscript
+          gnugrep
+          gnused
+          which
+          file
+        ]
+      }
+
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $LPDDIR/brdcpt720dwfilter
+
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $LPDDIR/brprintconf_dcpt720dw
+
+    wrapProgram $LPDDIR/brprintconf_dcpt720dw \
+      --set LD_PRELOAD "${lib.getLib libredirect}/lib/libredirect.so" \
+      --set NIX_REDIRECTS /opt=$out/opt
+
+    wrapProgram $LPDDIR/brdcpt720dwfilter \
+      --set LD_PRELOAD "${lib.getLib libredirect}/lib/libredirect.so" \
+      --set NIX_REDIRECTS /opt=$out/opt
+
+    mkdir -p "$out/lib/cups/filter" "$out/share/cups/model"
+
+    ln -s $out/opt/brother/Printers/dcpt720dw/cupswrapper/brother_lpdwrapper_dcpt720dw \
+      $out/lib/cups/filter/brother_lpdwrapper_dcpt720dw
+
+    ln -s "$out/opt/brother/Printers/dcpt720dw/cupswrapper/brother_dcpt720dw_printer_en.ppd" \
+      "$out/share/cups/model/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Brother DCP-T720DW printer driver";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mimahlavacek ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    downloadPage = "https://support.brother.com/g/b/downloadtop.aspx?c=cn_ot&lang=en&prod=dcpt720dw_all";
+    homepage = "http://www.brother.com/";
+  };
+})
