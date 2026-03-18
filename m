From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] cups-brother-hll3230cdw: migrate to by-name
Date: Wed, 18 Mar 2026 01:21:44 +0000
Message-ID: <500886.patch.209354aeb03f@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/209354aeb03fe2c1aa42ce259426f667ef969028
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../cu/cups-brother-hll3230cdw/package.nix    | 92 ++++++++++++++++++
 pkgs/misc/cups/drivers/hll3230cdw/default.nix | 97 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 92 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/hll3230cdw/default.nix

diff --git a/pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix b/pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix
new file mode 100644
index 000000000000..d9dd2af09eb5
--- /dev/null
+++ b/pkgs/by-name/cu/cups-brother-hll3230cdw/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation rec {
+  pname = "cups-brother-hll3230cdw";
+  version = "1.0.2";
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf103925/hll3230cdwpdrv-${version}-0.i386.deb";
+    sha256 = "9d49abc584bf22bc381510618a34107ead6ab14562b51831fefd6009947aa5a9";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.autoPatchelfHook
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.perl
+    pkgsi686Linux.gnused
+    pkgsi686Linux.libredirect
+  ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -pr opt "$out"
+    cp -pr usr/bin "$out/bin"
+    rm "$out/opt/brother/Printers/hll3230cdw/cupswrapper/cupswrapperhll3230cdw"
+
+    mkdir -p "$out/lib/cups/filter" "$out/share/cups/model"
+
+    ln -s "$out/opt/brother/Printers/hll3230cdw/cupswrapper/brother_lpdwrapper_hll3230cdw" \
+      "$out/lib/cups/filter/brother_lpdwrapper_hll3230cdw"
+    ln -s "$out/opt/brother/Printers/hll3230cdw/cupswrapper/brother_hll3230cdw_printer_en.ppd" \
+      "$out/share/cups/model/brother_hll3230cdw_printer_en.ppd"
+
+    runHook postInstall
+  '';
+
+  # Fix global references and replace auto discovery mechanism
+  # with hardcoded values.
+  #
+  # The configuration binary 'brprintconf_hll3230cdw' and lpd filter
+  # 'brhll3230cdwfilter' has hardcoded /opt format strings.  There isn't
+  # sufficient space in the binaries to substitute a path in the store, so use
+  # libredirect to get it to see the correct path.  The configuration binary
+  # also uses this format string to print configuration locations.  Here the
+  # wrapper output is processed to point into the correct location in the
+  # store.
+
+  postFixup = ''
+    substituteInPlace $out/opt/brother/Printers/hll3230cdw/lpd/filter_hll3230cdw \
+      --replace-fail "my \$BR_PRT_PATH =" "my \$BR_PRT_PATH = \"$out/opt/brother/Printers/hll3230cdw/\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"hll3230cdw\"; #"
+
+    substituteInPlace $out/opt/brother/Printers/hll3230cdw/cupswrapper/brother_lpdwrapper_hll3230cdw \
+      --replace-fail "PRINTER =~" "PRINTER = \"hll3230cdw\"; #" \
+      --replace-fail "my \$basedir = \`readlink \$0\`" "my \$basedir = \"$out/opt/brother/Printers/hll3230cdw/\""
+
+    wrapProgram $out/bin/brprintconf_hll3230cdw \
+      --set LD_PRELOAD "${pkgsi686Linux.libredirect}/lib/libredirect.so" \
+      --set NIX_REDIRECTS /opt=$out/opt
+
+    wrapProgram $out/opt/brother/Printers/hll3230cdw/lpd/brhll3230cdwfilter \
+      --set LD_PRELOAD "${pkgsi686Linux.libredirect}/lib/libredirect.so" \
+      --set NIX_REDIRECTS /opt=$out/opt
+
+    substituteInPlace $out/bin/brprintconf_hll3230cdw \
+      --replace-fail \"\$"@"\" \"\$"@\" | LD_PRELOAD= ${pkgsi686Linux.gnused}/bin/sed -E '/^(function list :|resource file
+    :).*/{s#/opt#$out/opt#}'"
+  '';
+
+  meta = {
+    description = "Brother HL-L3230CDW printer driver";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ aplund ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    homepage = "http://www.brother.com/";
+    downloadPage = "https://support.brother.com/g/b/downloadend.aspx?c=us&lang=en&prod=hll3230cdw_us_eu_as&os=128&dlid=dlf103925_000&flang=4&type3=10283";
+  };
+}
diff --git a/pkgs/misc/cups/drivers/hll3230cdw/default.nix b/pkgs/misc/cups/drivers/hll3230cdw/default.nix
deleted file mode 100644
index f954eee5cf65..000000000000
--- a/pkgs/misc/cups/drivers/hll3230cdw/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  perl,
-  gnused,
-  dpkg,
-  makeWrapper,
-  autoPatchelfHook,
-  libredirect,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cups-brother-hll3230cdw";
-  version = "1.0.2";
-  src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf103925/hll3230cdwpdrv-${version}-0.i386.deb";
-    sha256 = "9d49abc584bf22bc381510618a34107ead6ab14562b51831fefd6009947aa5a9";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    makeWrapper
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    perl
-    gnused
-    libredirect
-  ];
-
-  unpackPhase = "dpkg-deb -x $src .";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out"
-    cp -pr opt "$out"
-    cp -pr usr/bin "$out/bin"
-    rm "$out/opt/brother/Printers/hll3230cdw/cupswrapper/cupswrapperhll3230cdw"
-
-    mkdir -p "$out/lib/cups/filter" "$out/share/cups/model"
-
-    ln -s "$out/opt/brother/Printers/hll3230cdw/cupswrapper/brother_lpdwrapper_hll3230cdw" \
-      "$out/lib/cups/filter/brother_lpdwrapper_hll3230cdw"
-    ln -s "$out/opt/brother/Printers/hll3230cdw/cupswrapper/brother_hll3230cdw_printer_en.ppd" \
-      "$out/share/cups/model/brother_hll3230cdw_printer_en.ppd"
-
-    runHook postInstall
-  '';
-
-  # Fix global references and replace auto discovery mechanism
-  # with hardcoded values.
-  #
-  # The configuration binary 'brprintconf_hll3230cdw' and lpd filter
-  # 'brhll3230cdwfilter' has hardcoded /opt format strings.  There isn't
-  # sufficient space in the binaries to substitute a path in the store, so use
-  # libredirect to get it to see the correct path.  The configuration binary
-  # also uses this format string to print configuration locations.  Here the
-  # wrapper output is processed to point into the correct location in the
-  # store.
-
-  postFixup = ''
-    substituteInPlace $out/opt/brother/Printers/hll3230cdw/lpd/filter_hll3230cdw \
-      --replace "my \$BR_PRT_PATH =" "my \$BR_PRT_PATH = \"$out/opt/brother/Printers/hll3230cdw/\"; #" \
-      --replace "PRINTER =~" "PRINTER = \"hll3230cdw\"; #"
-
-    substituteInPlace $out/opt/brother/Printers/hll3230cdw/cupswrapper/brother_lpdwrapper_hll3230cdw \
-      --replace "PRINTER =~" "PRINTER = \"hll3230cdw\"; #" \
-      --replace "my \$basedir = \`readlink \$0\`" "my \$basedir = \"$out/opt/brother/Printers/hll3230cdw/\""
-
-    wrapProgram $out/bin/brprintconf_hll3230cdw \
-      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-      --set NIX_REDIRECTS /opt=$out/opt
-
-    wrapProgram $out/opt/brother/Printers/hll3230cdw/lpd/brhll3230cdwfilter \
-      --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
-      --set NIX_REDIRECTS /opt=$out/opt
-
-    substituteInPlace $out/bin/brprintconf_hll3230cdw \
-      --replace \"\$"@"\" \"\$"@\" | LD_PRELOAD= ${gnused}/bin/sed -E '/^(function list :|resource file :).*/{s#/opt#$out/opt#}'"
-  '';
-
-  meta = {
-    description = "Brother HL-L3230CDW printer driver";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ aplund ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    homepage = "http://www.brother.com/";
-    downloadPage = "https://support.brother.com/g/b/downloadend.aspx?c=us&lang=en&prod=hll3230cdw_us_eu_as&os=128&dlid=dlf103925_000&flang=4&type3=10283";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcef31132a1c..27d4fbd62aa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11113,8 +11113,6 @@ with pkgs;
 
   dcpj785dw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcpj785dw { }).cupswrapper;
 
-  cups-brother-hll3230cdw = pkgsi686Linux.callPackage ../misc/cups/drivers/hll3230cdw { };
-
   # this driver ships with pre-compiled 32-bit binary libraries
   cnijfilter_2_80 = pkgsi686Linux.callPackage ../misc/cups/drivers/cnijfilter_2_80 { };
 
