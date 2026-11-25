From: "ee5cd7d5d" <pedrodper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mfc1810: init at 3.0.1-1
Date: Wed, 25 Nov 2026 13:17:34 +0000
Message-ID: <593061.patch.a7643a54a2c7@nixpkgs.nixlore.dev>
In-Reply-To: <593061@nixpkgs.nixlore.dev>
References: <593061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593061/commits/a7643a54a2c7d2a90d65ee0e340f9fb911afe7a3
X-GitHub-Login: ee5cd7d5d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/mf/mfc1810cupswrapper/package.nix |  96 ++++++++++++++++
 pkgs/by-name/mf/mfc1810lpr/package.nix        | 107 ++++++++++++++++++
 2 files changed, 203 insertions(+)
 create mode 100644 pkgs/by-name/mf/mfc1810cupswrapper/package.nix
 create mode 100644 pkgs/by-name/mf/mfc1810lpr/package.nix

diff --git a/pkgs/by-name/mf/mfc1810cupswrapper/package.nix b/pkgs/by-name/mf/mfc1810cupswrapper/package.nix
new file mode 100644
index 000000000000..dc518a13eb20
--- /dev/null
+++ b/pkgs/by-name/mf/mfc1810cupswrapper/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  patchelf,
+  pkgsi686Linux,
+  mfc1810lpr,
+  coreutils,
+  gnugrep,
+  gnused,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mfc1810cupswrapper";
+  version = "3.0.1-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf100416/${pname}-${version}.i386.deb";
+    hash = "sha256-TfZBmYz73c5NM2Qu5ZQEnRJAISraSxmBI4b5AxcR1Pw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    dpkg
+    patchelf
+    makeWrapper
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    mkdir src && cd src
+    dpkg-deb -x $src .
+    runHook postUnpack
+  '';
+
+  dontBuild = true;
+  dontStrip = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    lpr=${mfc1810lpr}/opt/brother/Printers/MFC1810
+    dir=$out/opt/brother/Printers/MFC1810
+
+    mkdir -p $out
+    cp -r opt $out/
+
+    # brcupsconfig4 ships here as a 32-bit i386 binary, same as mfc1810lpr's
+    for f in $(find $out -type f); do
+      if patchelf --print-interpreter "$f" >/dev/null 2>&1; then
+        chmod +x "$f"
+        patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 "$f"
+      fi
+    done
+
+    # The wrapper script build /opt/brother/Printers/$PRINTER using a var
+    f=$dir/cupswrapper/brother_lpdwrapper_MFC1810
+    substituteInPlace "$f" \
+      --replace-fail 'BASEDIR=/opt/brother/Printers/$PRINTER/' "BASEDIR=$lpr/" \
+      --replace-fail '/opt/brother/Printers/$PRINTER//inf/brMFC1810rc' "$lpr/inf/brMFC1810rc" \
+      --replace-fail '/opt/brother/Printers/$PRINTER//cupswrapper/brcupsconfig4' "$dir/cupswrapper/brcupsconfig4"
+
+    mkdir -p $out/lib/cups/filter $out/share/cups/model
+    ln -s $dir/cupswrapper/brother_lpdwrapper_MFC1810 $out/lib/cups/filter/brother_lpdwrapper_MFC1810
+    ln -s $dir/cupswrapper/brother-MFC1810-cups-en.ppd $out/share/cups/model/brother-MFC1810-cups-en.ppd
+
+    chmod +x $dir/cupswrapper/brother_lpdwrapper_MFC1810
+    wrapProgram $dir/cupswrapper/brother_lpdwrapper_MFC1810 --prefix PATH : ${
+      lib.makeBinPath [
+        coreutils
+        gnugrep
+        gnused
+      ]
+    }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Brother MFC-1810 CUPS wrapper driver";
+    longDescription = "CUPS wrapper and PPD for the Brother MFC-1810 (USB). Use together with mfc1810lpr.";
+    homepage = "https://support.brother.com/g/b/producttop.aspx?c=gb&lang=en&prod=mfc1810_all";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.gpl2Plus;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = with lib.maintainers; [ ee5cd7d5d ];
+  };
+}
diff --git a/pkgs/by-name/mf/mfc1810lpr/package.nix b/pkgs/by-name/mf/mfc1810lpr/package.nix
new file mode 100644
index 000000000000..646e0c416e90
--- /dev/null
+++ b/pkgs/by-name/mf/mfc1810lpr/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  patchelf,
+  pkgsi686Linux,
+  coreutils,
+  gnugrep,
+  gnused,
+  gawk,
+  file,
+  ghostscript,
+  a2ps,
+  which,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mfc1810lpr";
+  version = "3.0.1-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf100414/${pname}-${version}.i386.deb";
+    hash = "sha256-O4BCwcSi1h9b8T42eCZdE1eiBr66nxH4yEFWp2mgW/Y=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    patchelf
+    makeWrapper
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+    mkdir src && cd src
+    dpkg-deb -x $src .
+    runHook postUnpack
+  '';
+
+  dontBuild = true;
+  dontStrip = true;
+  dontPatchELF = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r opt $out/
+    [ -d usr ] && cp -r usr $out/
+    [ -d var ] && cp -r var $out/
+
+    dir=$out/opt/brother/Printers/MFC1810
+
+    # Brother ships 32-bit i386 binaries: point them at the 32-bit loader.
+    for f in $(find $out -type f); do
+      if patchelf --print-interpreter "$f" >/dev/null 2>&1; then
+        chmod +x "$f"
+        patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 "$f"
+      fi
+    done
+
+    # Scripts hardcode /opt/brother/...: rewrite to the store path.
+    for f in $(grep -rIl "/opt/brother/Printers/MFC1810" $out); do
+      substituteInPlace "$f" --replace-fail "/opt/brother/Printers/MFC1810" "$dir"
+    done
+
+    # setupPrintcap builds the same path from a positional-arg variable
+    substituteInPlace "$dir/inf/setupPrintcap" \
+      --replace-fail '/opt/brother/Printers/$BRPRINTER_NAME/lpd/filter_''${BRPRINTER_NAME}' "$dir/lpd/filter_MFC1810"
+
+    # Shell-script filters need standard tools on PATH.
+    for f in $dir/lpd/filter*; do
+      if head -c2 "$f" | grep -q '#!'; then
+        wrapProgram "$f" --prefix PATH : ${
+          lib.makeBinPath [
+            coreutils
+            gnugrep
+            gnused
+            gawk
+            file
+            ghostscript
+            a2ps
+            which
+          ]
+        }
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Brother MFC-1810 LPR driver";
+    homepage = "https://support.brother.com/g/b/producttop.aspx?c=gb&lang=en&prod=mfc1810_all";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = with lib.maintainers; [ ee5cd7d5d ];
+  };
+}
