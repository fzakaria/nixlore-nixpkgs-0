From: "Mateo" <79337611+mateowoetam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added nixpkg for the Brother DCP-T730DW printer.
Date: Thu, 09 Oct 2025 22:10:33 +0000
Message-ID: <450466.patch.d7557d6903a6@nixpkgs.nixlore.dev>
In-Reply-To: <450466@nixpkgs.nixlore.dev>
References: <450466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450466/commits/d7557d6903a6c732056843e16ed4326e7d77acb4
X-GitHub-Login: mateowoetam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cu/cups-brother-dcpt730dw/package.nix     | 112 ++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/cu/cups-brother-dcpt730dw/package.nix

diff --git a/pkgs/by-name/cu/cups-brother-dcpt730dw/package.nix b/pkgs/by-name/cu/cups-brother-dcpt730dw/package.nix
new file mode 100644
index 000000000000..32dd31c8780a
--- /dev/null
+++ b/pkgs/by-name/cu/cups-brother-dcpt730dw/package.nix
@@ -0,0 +1,112 @@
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
+  makeWrapper,
+  libredirect,
+  debugLvl ? "0",
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cups-brother-dcpt730dw";
+  version = "3.6.1-1";
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf106527/dcpt730dwpdrv-${version}.amd64.deb";
+    hash = "sha256-tEC2iNa+LpqaaaK/TfP1bJDVLhSYWLz944VesMoFGJA=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+  ];
+  buildInputs = [ perl ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    dpkg-deb -x $src $out
+
+    LPDDIR=$out/opt/brother/Printers/dcpt730dw/lpd
+    WRAPPER=$out/opt/brother/Printers/dcpt730dw/cupswrapper/brother_lpdwrapper_dcpt730dw
+
+    ln -s $LPDDIR/${stdenv.hostPlatform.linuxArch}/* $LPDDIR/
+
+    substituteInPlace $WRAPPER \
+      --replace-fail "PRINTER =~" "PRINTER = \"dcpt730dw\"; #" \
+      --replace-fail "basedir =~" "basedir = \"$out/opt/brother/Printers/dcpt730dw/\"; #" \
+      --replace-fail "lpdconf = " "lpdconf = \$lpddir.'/'.\$LPDCONFIGEXE.\$PRINTER; #" \
+      --replace-fail "\$DEBUG=0;" "\$DEBUG=${debugLvl};"
+
+    substituteInPlace $LPDDIR/filter_dcpt730dw \
+      --replace-fail "BR_PRT_PATH =~" "BR_PRT_PATH = \"$out/opt/brother/Printers/dcpt730dw/\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"dcpt730dw\"; #"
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
+    wrapProgram $LPDDIR/filter_dcpt730dw \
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
+      $LPDDIR/brdcpt730dwfilter
+
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      $LPDDIR/brprintconf_dcpt730dw
+
+    wrapProgram $LPDDIR/brprintconf_dcpt730dw \
+      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+      --set NIX_REDIRECTS /opt=$out/opt
+
+    wrapProgram $LPDDIR/brdcpt730dwfilter \
+      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
+      --set NIX_REDIRECTS /opt=$out/opt
+
+    mkdir -p "$out/lib/cups/filter" "$out/share/cups/model"
+
+    ln -s $out/opt/brother/Printers/dcpt730dw/cupswrapper/brother_lpdwrapper_dcpt730dw \
+      $out/lib/cups/filter/brother_lpdwrapper_dcpt730dw
+
+    ln -s "$out/opt/brother/Printers/dcpt730dw/cupswrapper/brother_dcpt730dw_printer_en.ppd" \
+      "$out/share/cups/model/"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Brother DCP-T730DW printer driver";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ u2x1 ];
+    platforms = [
+      "x86_64-linux"
+    ];
+    downloadPage = "https://support.brother.com/g/b/downloadtop.aspx?c=cn_ot&lang=en&prod=dcpt730dw_cn";
+    homepage = "http://www.brother.com/";
+  };
+}
