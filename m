From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] samsung-unified-linux-driver_1_00_37: migrate to by-name
Date: Wed, 18 Mar 2026 01:21:36 +0000
Message-ID: <500886.patch.0e8c9f8876f1@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/0e8c9f8876f1ef9def19d4c62b20a86ab8d3765d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../package.nix                               | 108 ++++++++++++++++++
 pkgs/misc/cups/drivers/samsung/1.00.37.nix    | 108 ------------------
 pkgs/top-level/all-packages.nix               |   1 -
 3 files changed, 108 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/samsung/1.00.37.nix

diff --git a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix
new file mode 100644
index 000000000000..09a45716973c
--- /dev/null
+++ b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_37/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cups,
+  libusb-compat-0_1,
+  libxml2,
+}:
+
+let
+
+  arch = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "samsung-unified-linux-driver";
+  version = "1.00.37";
+
+  src = fetchurl {
+    sha256 = "0r66l9zp0p1qgakh4j08hynwsr4lsgq5yrpxyr0x4ldvl0z2b1bb";
+    url = "https://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${finalAttrs.version}.tar.gz";
+  };
+
+  buildInputs = [
+    cups
+    libusb-compat-0_1
+    libxml2
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -R ${arch}/{gettext,pstosecps,rastertospl,smfpnetdiscovery,usbresetter} $out/bin
+
+    mkdir -p $out/etc/sane.d/dll.d/
+    install -m644 noarch/etc/smfp.conf $out/etc/sane.d
+    echo smfp >> $out/etc/sane.d/dll.d/smfp-scanner.conf
+
+    mkdir -p $out/lib
+    install -m755 ${arch}/libscmssc.so* $out/lib
+
+    mkdir -p $out/lib/cups/backend
+    ln -s $out/bin/smfpnetdiscovery $out/lib/cups/backend
+
+    mkdir -p $out/lib/cups/filter
+    ln -s $out/bin/{pstosecps,rastertospl} $out/lib/cups/filter
+    ln -s $ghostscript/bin/gs $out/lib/cups/filter
+
+    mkdir -p $out/lib/sane
+    install -m755 ${arch}/libsane-smfp.so* $out/lib/sane
+    ln -s libsane-smfp.so.1.0.1 $out/lib/sane/libsane-smfp.so.1
+    ln -s libsane-smfp.so.1     $out/lib/sane/libsane-smfp.so
+
+    mkdir -p $out/lib/udev/rules.d
+    (
+      OEM_FILE=noarch/oem.conf
+      INSTALL_LOG_FILE=/dev/null
+      . noarch/scripting_utils
+      . noarch/package_utils
+      . noarch/scanner-script.pkg
+      fill_full_template noarch/etc/smfp.rules.in $out/lib/udev/rules.d/60_smfp_samsung.rules
+      chmod -x $out/lib/udev/rules.d/60_smfp_samsung.rules
+    )
+
+    mkdir -p $out/share
+    cp -R noarch/share/* $out/share
+    gzip -9 $out/share/ppd/*.ppd
+    rm -r $out/share/locale/*/*/install.mo
+
+    mkdir -p $out/share/cups
+    cd $out/share/cups
+    ln -s ../ppd .
+    ln -s ppd model
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    for bin in "$out/bin/"*; do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$bin"
+      patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$bin"
+    done
+
+    patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$out/lib/libscmssc.so"
+    patchelf --set-rpath "$out/lib:${libxml2.out}/lib:${libusb-compat-0_1.out}/lib" "$out/lib/sane/libsane-smfp.so.1.0.1"
+
+    ln -s ${lib.getLib stdenv.cc.cc}/lib/libstdc++.so.6 $out/lib/
+  '';
+
+  # all binaries are already stripped
+  dontStrip = true;
+
+  # we did this in prefixup already
+  dontPatchELF = true;
+
+  meta = {
+    description = "Unified Linux Driver for Samsung printers and scanners";
+    homepage = "http://www.bchemnet.com/suldr";
+    downloadPage = "http://www.bchemnet.com/suldr/driver/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+
+    # Tested on linux-x86_64. Might work on linux-i386.
+    # Probably won't work on anything else.
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/misc/cups/drivers/samsung/1.00.37.nix b/pkgs/misc/cups/drivers/samsung/1.00.37.nix
deleted file mode 100644
index 09a45716973c..000000000000
--- a/pkgs/misc/cups/drivers/samsung/1.00.37.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cups,
-  libusb-compat-0_1,
-  libxml2,
-}:
-
-let
-
-  arch = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "samsung-unified-linux-driver";
-  version = "1.00.37";
-
-  src = fetchurl {
-    sha256 = "0r66l9zp0p1qgakh4j08hynwsr4lsgq5yrpxyr0x4ldvl0z2b1bb";
-    url = "https://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${finalAttrs.version}.tar.gz";
-  };
-
-  buildInputs = [
-    cups
-    libusb-compat-0_1
-    libxml2
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -R ${arch}/{gettext,pstosecps,rastertospl,smfpnetdiscovery,usbresetter} $out/bin
-
-    mkdir -p $out/etc/sane.d/dll.d/
-    install -m644 noarch/etc/smfp.conf $out/etc/sane.d
-    echo smfp >> $out/etc/sane.d/dll.d/smfp-scanner.conf
-
-    mkdir -p $out/lib
-    install -m755 ${arch}/libscmssc.so* $out/lib
-
-    mkdir -p $out/lib/cups/backend
-    ln -s $out/bin/smfpnetdiscovery $out/lib/cups/backend
-
-    mkdir -p $out/lib/cups/filter
-    ln -s $out/bin/{pstosecps,rastertospl} $out/lib/cups/filter
-    ln -s $ghostscript/bin/gs $out/lib/cups/filter
-
-    mkdir -p $out/lib/sane
-    install -m755 ${arch}/libsane-smfp.so* $out/lib/sane
-    ln -s libsane-smfp.so.1.0.1 $out/lib/sane/libsane-smfp.so.1
-    ln -s libsane-smfp.so.1     $out/lib/sane/libsane-smfp.so
-
-    mkdir -p $out/lib/udev/rules.d
-    (
-      OEM_FILE=noarch/oem.conf
-      INSTALL_LOG_FILE=/dev/null
-      . noarch/scripting_utils
-      . noarch/package_utils
-      . noarch/scanner-script.pkg
-      fill_full_template noarch/etc/smfp.rules.in $out/lib/udev/rules.d/60_smfp_samsung.rules
-      chmod -x $out/lib/udev/rules.d/60_smfp_samsung.rules
-    )
-
-    mkdir -p $out/share
-    cp -R noarch/share/* $out/share
-    gzip -9 $out/share/ppd/*.ppd
-    rm -r $out/share/locale/*/*/install.mo
-
-    mkdir -p $out/share/cups
-    cd $out/share/cups
-    ln -s ../ppd .
-    ln -s ppd model
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    for bin in "$out/bin/"*; do
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$bin"
-      patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$bin"
-    done
-
-    patchelf --set-rpath "$out/lib:${lib.getLib cups}/lib" "$out/lib/libscmssc.so"
-    patchelf --set-rpath "$out/lib:${libxml2.out}/lib:${libusb-compat-0_1.out}/lib" "$out/lib/sane/libsane-smfp.so.1.0.1"
-
-    ln -s ${lib.getLib stdenv.cc.cc}/lib/libstdc++.so.6 $out/lib/
-  '';
-
-  # all binaries are already stripped
-  dontStrip = true;
-
-  # we did this in prefixup already
-  dontPatchELF = true;
-
-  meta = {
-    description = "Unified Linux Driver for Samsung printers and scanners";
-    homepage = "http://www.bchemnet.com/suldr";
-    downloadPage = "http://www.bchemnet.com/suldr/driver/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-
-    # Tested on linux-x86_64. Might work on linux-i386.
-    # Probably won't work on anything else.
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79d61c2ea958..cf6bcfc48f61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11377,7 +11377,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
   samsung-unified-linux-driver = res.samsung-unified-linux-driver_4_01_17;
 
