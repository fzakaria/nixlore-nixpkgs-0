From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparrow: 2.2.3 -> 2.3.0
Date: Mon, 06 Oct 2025 15:32:46 +0000
Message-ID: <449169.patch.9992c7e3d34b@nixpkgs.nixlore.dev>
In-Reply-To: <449169@nixpkgs.nixlore.dev>
References: <449169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449169/commits/9992c7e3d34b4869937b9971f86b43cae57f1023
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update sparrow
- Re-write package using bundled JDK
- Rename executable from sparrow-desktop to sparrow
---
 pkgs/by-name/sp/sparrow/package.nix | 400 ++++++++++------------------
 1 file changed, 148 insertions(+), 252 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 10d0ad29f679..30571022aef2 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -1,22 +1,36 @@
 {
-  stdenv,
   stdenvNoCC,
+  stdenv,
   lib,
-  makeWrapper,
   fetchurl,
   makeDesktopItem,
   copyDesktopItems,
-  autoPatchelfHook,
-  zulu24,
-  gtk3,
-  gsettings-desktop-schemas,
-  writeScript,
-  bash,
-  gnugrep,
-  tor,
+  buildFHSEnv,
+
+  # temurin JDK dependencies
+  alsa-lib,
+  fontconfig,
+  freetype,
+  libffi,
+  xorg,
   zlib,
+  cups,
+  cairo,
+  glib,
+  gtk3,
+  libGL,
+
+  # tor dependencies
+  libevent,
+  openssl,
+  xz,
+  zstd,
+  scrypt,
+  libseccomp,
+  systemd,
+  libcap,
+
   imagemagick,
-  gzip,
   gnupg,
   libusb1,
   pcsclite,
@@ -24,11 +38,6 @@
 }:
 
 let
-  pname = "sparrow";
-  version = "2.2.3";
-
-  openjdk = zulu24.override { enableJavaFX = true; };
-
   sparrowArch =
     {
       x86_64-linux = "x86_64";
@@ -36,262 +45,149 @@ let
     }
     ."${stdenvNoCC.hostPlatform.system}";
 
-  # nixpkgs-update: no auto update
-  src = fetchurl {
-    url = "https://github.com/sparrowwallet/${pname}/releases/download/${version}/sparrowwallet-${version}-${sparrowArch}.tar.gz";
-    hash =
-      {
-        x86_64-linux = "sha256-MsERgfJGpxRkQm4Ww30Tc95kThjlgI+nO4bq2zNGdeU=";
-        aarch64-linux = "sha256-31x4Ck/+Fa6CvBb6o9ncVH99Zeh0DUVv/hqVN31ysHk=";
-      }
-      ."${stdenvNoCC.hostPlatform.system}";
+  sparrow-unwrapped = stdenvNoCC.mkDerivation rec {
+    version = "2.3.0";
+    pname = "sparrow-unwrapped";
+    nativeBuildInputs = [
+      copyDesktopItems
+      udevCheckHook
+      imagemagick
+      gnupg
+    ];
 
-    # nativeBuildInputs, downloadToTemp, and postFetch are used to verify the signed upstream package.
-    # The signature is not a self-contained file. Instead the SHA256 of the package is added to a manifest file.
+    # nixpkgs-update: no auto update
+    src = fetchurl {
+      url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrowwallet-${version}-${sparrowArch}.tar.gz";
+      hash =
+        {
+          x86_64-linux = "sha256-PmZpxyTXzQMIAGH0edxEHCwzb+k8HBJYXnfyZkpCnoM=";
+          aarch64-linux = "sha256-H4S07T/oskEe8QcBieUogaZGVRJ+CihaH569e5QUScc=";
+        }
+        ."${stdenvNoCC.hostPlatform.system}";
+    };
+
+    # preUnpack is used to verify the signed upstream package.
+    # The signature is not a self-contained file.
+    # Instead the SHA256 of the package is added to a manifest file.
     # The manifest file is signed by the owner of the public key, Craig Raw.
     # Thus to verify the signed package, the manifest is verified with the public key,
     # and then the package is verified against the manifest.
     # The public key is obtained from https://keybase.io/craigraw/pgp_keys.asc
     # and is included in this repo to provide reproducibility.
-    nativeBuildInputs = [ gnupg ];
-    downloadToTemp = true;
-
-    postFetch = ''
-      pushd $(mktemp -d)
-      export GNUPGHOME=$PWD/gnupg
-      mkdir -m 700 -p $GNUPGHOME
-      ln -s ${manifest} ./manifest.txt
-      ln -s ${manifestSignature} ./manifest.txt.asc
-      ln -s $downloadedFile ./sparrowwallet-${version}-${sparrowArch}.tar.gz
-      gpg --import ${publicKey}
-      gpg --verify manifest.txt.asc manifest.txt
-      sha256sum -c --ignore-missing manifest.txt
-      popd
-      mv $downloadedFile $out
-    '';
-  };
-
-  manifest = fetchurl {
-    url = "https://github.com/sparrowwallet/${pname}/releases/download/${version}/${pname}-${version}-manifest.txt";
-    hash = "sha256-qPIllqFqe84BSIcYYYa+rKJvSpN/QnomHnsOoTxlyl4=";
-  };
-
-  manifestSignature = fetchurl {
-    url = "https://github.com/sparrowwallet/${pname}/releases/download/${version}/${pname}-${version}-manifest.txt.asc";
-    hash = "sha256-PpruG9l7MhI30b6dd96KAkkQvyMNuh36GtmEdYaRgac=";
-  };
-
-  publicKey = ./publickey.asc;
-
-  launcher = writeScript "sparrow" ''
-    #! ${bash}/bin/bash
-    params=(
-      -Dsun.security.smartcardio.library=${pcsclite.lib}/lib/libpcsclite.so.1
-      --module-path @out@/lib:@jdkModules@/modules
-      --add-opens=javafx.graphics/com.sun.javafx.css=org.controlsfx.controls
-      --add-opens=javafx.graphics/javafx.scene=org.controlsfx.controls
-      --add-opens=javafx.controls/com.sun.javafx.scene.control.behavior=org.controlsfx.controls
-      --add-opens=javafx.controls/com.sun.javafx.scene.control.inputmap=org.controlsfx.controls
-      --add-opens=javafx.graphics/com.sun.javafx.scene.traversal=org.controlsfx.controls
-      --add-opens=javafx.base/com.sun.javafx.event=org.controlsfx.controls
-      --add-opens=javafx.controls/javafx.scene.control.cell=com.sparrowwallet.sparrow
-      --add-opens=org.controlsfx.controls/impl.org.controlsfx.skin=com.sparrowwallet.sparrow
-      --add-opens=org.controlsfx.controls/impl.org.controlsfx.skin=javafx.fxml
-      --add-opens=javafx.graphics/com.sun.javafx.tk=centerdevice.nsmenufx
-      --add-opens=javafx.graphics/com.sun.javafx.tk.quantum=centerdevice.nsmenufx
-      --add-opens=javafx.graphics/com.sun.glass.ui=centerdevice.nsmenufx
-      --add-opens=javafx.controls/com.sun.javafx.scene.control=centerdevice.nsmenufx
-      --add-opens=javafx.graphics/com.sun.javafx.menu=centerdevice.nsmenufx
-      --add-opens=javafx.graphics/com.sun.glass.ui=com.sparrowwallet.sparrow
-      --add-opens=javafx.graphics/javafx.scene.input=com.sparrowwallet.sparrow
-      --add-opens=javafx.graphics/com.sun.javafx.application=com.sparrowwallet.sparrow
-      --add-opens=java.base/java.net=com.sparrowwallet.sparrow
-      --add-opens=java.base/java.io=com.google.gson
-      --add-opens=java.smartcardio/sun.security.smartcardio=com.sparrowwallet.sparrow
-      --add-reads=com.sparrowwallet.merged.module=java.desktop
-      --add-reads=com.sparrowwallet.merged.module=java.sql
-      --add-reads=com.sparrowwallet.merged.module=com.sparrowwallet.sparrow
-      --add-reads=com.sparrowwallet.merged.module=ch.qos.logback.classic
-      --add-reads=com.sparrowwallet.merged.module=org.slf4j
-      --add-reads=com.sparrowwallet.merged.module=com.fasterxml.jackson.databind
-      --add-reads=com.sparrowwallet.merged.module=com.fasterxml.jackson.annotation
-      --add-reads=com.sparrowwallet.merged.module=com.fasterxml.jackson.core
-      --add-reads=com.sparrowwallet.merged.module=co.nstant.in.cbor
-      --add-reads=kotlin.stdlib=kotlinx.coroutines.core
-      -m com.sparrowwallet.sparrow
-    )
-
-    XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS ${openjdk}/bin/java ''${params[@]} $@
-  '';
-
-  torWrapper = writeScript "tor-wrapper" ''
-    #! ${bash}/bin/bash
-
-    exec ${tor}/bin/tor "$@"
-  '';
-
-  jdk-modules = stdenvNoCC.mkDerivation {
-    name = "jdk-modules";
-    nativeBuildInputs = [ openjdk ];
-    dontUnpack = true;
-
-    buildPhase = ''
-      # Extract the JDK's JIMAGE and generate a list of modules.
-      mkdir modules
-      pushd modules
-      jimage extract ${openjdk}/lib/modules
-      ls | xargs -d " " -- echo > ../manifest.txt
-      popd
-    '';
-
-    installPhase = ''
-      mkdir -p $out
-      cp manifest.txt $out/
-      cp -r modules/ $out/
-    '';
-  };
-
-  sparrow-modules = stdenvNoCC.mkDerivation {
-    pname = "sparrow-modules";
-    inherit version src;
-    nativeBuildInputs = [
-      makeWrapper
-      gzip
-      gnugrep
-      openjdk
-      autoPatchelfHook
-      (lib.getLib stdenv.cc.cc)
-      zlib
-      libusb1
+    preUnpack =
+      let
+        manifest = fetchurl {
+          url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt";
+          hash = "sha256-QNlbu9Y7kJ0fvqHubyP8/yAIEiw6mWzVnsyJTXJcWqk=";
+        };
+
+        manifestSignature = fetchurl {
+          url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt.asc";
+          hash = "sha256-H3PDTGypdqhCtCXTecwLUNrlhGvxESDaKb4O2LOXXbA=";
+        };
+
+        publicKey = ./publickey.asc;
+      in
+      ''
+        pushd $(mktemp -d)
+        export GNUPGHOME=$PWD/gnupg
+        mkdir -m 700 -p $GNUPGHOME
+        ln -s ${manifest} ./manifest.txt
+        ln -s ${manifestSignature} ./manifest.txt.asc
+        ln -s $src ./sparrowwallet-${version}-${sparrowArch}.tar.gz
+        gpg --import ${publicKey}
+        gpg --verify manifest.txt.asc manifest.txt
+        sha256sum -c --ignore-missing manifest.txt
+        popd
+      '';
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "sparrow";
+        exec = "sparrow";
+        icon = "sparrow";
+        desktopName = "Sparrow Bitcoin Wallet";
+        genericName = "Bitcoin Wallet";
+        categories = [
+          "Finance"
+          "Network"
+        ];
+        mimeTypes = [
+          "application/psbt"
+          "application/bitcoin-transaction"
+          "x-scheme-handler/bitcoin"
+          "x-scheme-handler/auth47"
+          "x-scheme-handler/lightning"
+        ];
+        startupWMClass = "Sparrow";
+      })
     ];
 
-    buildPhase = ''
-      # Extract Sparrow's JIMAGE and generate a list of them.
-      mkdir modules
-      pushd modules
-      jimage extract ../lib/runtime/lib/modules
-
-      # Delete JDK modules
-      cat ${jdk-modules}/manifest.txt | xargs -I {} -- rm -fR {}
+    installPhase = ''
+      runHook preInstall
 
-      # Delete unneeded native libs.
+      mkdir -p $out/bin
+      mkdir -p $out/etc/udev
+      mkdir -p $out/share/icons/hicolor
+      cp bin/Sparrow $out/bin/
+      cp -r lib/ $out/
+      rm $out/lib/runtime/conf/udev/README.md
 
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/freebsd-x86-64
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/freebsd-x86
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-arm
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-armel
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-mips64el
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-ppc
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-ppc64le
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-s390x
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/linux-x86
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/openbsd-x86-64
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/openbsd-x86
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/sunos-sparc
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/sunos-sparcv9
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/sunos-x86-64
-      rm -fR com.sparrowwallet.merged.module/com/sun/jna/sunos-x86
-      rm -fR com.github.sarxos.webcam.capture/com/github/sarxos/webcam/ds/buildin/lib/linux_armel
-      rm -fR com.github.sarxos.webcam.capture/com/github/sarxos/webcam/ds/buildin/lib/linux_armhf
-      rm -fR com.github.sarxos.webcam.capture/com/github/sarxos/webcam/ds/buildin/lib/linux_x86
-      rm -fR openpnp.capture.java/darwin-aarch64
-      rm -fR openpnp.capture.java/darwin-x86-64
-      rm -fR openpnp.capture.java/win32-x86-64
-      rm -fR com.nativelibs4java.bridj/org/bridj/lib/linux_arm32_armel
-      rm -fR com.nativelibs4java.bridj/org/bridj/lib/linux_armel
-      rm -fR com.nativelibs4java.bridj/org/bridj/lib/linux_armhf
-      rm -fR com.nativelibs4java.bridj/org/bridj/lib/linux_x86
-      rm -fR com.nativelibs4java.bridj/org/bridj/lib/sunos_x64
-      rm -fR com.nativelibs4java.bridj/org/bridj/lib/sunos_x86
-      rm -fR com.sparrowwallet.merged.module/linux-arm
-      rm -fR com.sparrowwallet.merged.module/linux-x86
-      rm -fR com.fazecast.jSerialComm/FreeBSD
-      rm -fR com.fazecast.jSerialComm/OpenBSD
-      rm -fR com.fazecast.jSerialComm/Android
-      rm -fR com.fazecast.jSerialComm/Solaris
+      for n in 16 24 32 48 64 96 128 256; do
+        size=$n"x"$n
+        mkdir -p $out/share/icons/hicolor/$size/apps
+        convert lib/Sparrow.png -resize $size $out/share/icons/hicolor/$size/apps/sparrow.png
+      done;
 
-      ls | xargs -d " " -- echo > ../manifest.txt
-      find . | grep "\.so$" | xargs -- chmod ugo+x
-      popd
+      mkdir -p $out/etc/udev/
+      ln -s $out/lib/runtime/conf/udev $out/etc/udev/rules.d
 
-      # Replace the embedded Tor binary (which is in a Tar archive)
-      # with one from Nixpkgs.
-      gzip -c ${torWrapper}  > tor.gz
-      cp tor.gz modules/io.matthewnelson.kmp.tor.resource.exec.tor/io/matthewnelson/kmp/tor/resource/exec/tor/native/linux-libc/${sparrowArch}/tor.gz
+      runHook postInstall
     '';
 
-    installPhase = ''
-      mkdir -p $out
-      cp manifest.txt $out/
-      cp -r modules/ $out/
-    '';
+    doInstallCheck = true;
   };
 in
-stdenvNoCC.mkDerivation rec {
-  inherit version src;
+buildFHSEnv {
   pname = "sparrow";
-  nativeBuildInputs = [
-    makeWrapper
-    copyDesktopItems
-    udevCheckHook
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "sparrow-desktop";
-      exec = "sparrow-desktop";
-      icon = "sparrow-desktop";
-      desktopName = "Sparrow Bitcoin Wallet";
-      genericName = "Bitcoin Wallet";
-      categories = [
-        "Finance"
-        "Network"
-      ];
-      mimeTypes = [
-        "application/psbt"
-        "application/bitcoin-transaction"
-        "x-scheme-handler/bitcoin"
-        "x-scheme-handler/auth47"
-        "x-scheme-handler/lightning"
-      ];
-      startupWMClass = "Sparrow";
-    })
+  version = sparrow-unwrapped.version;
+  runScript = "${sparrow-unwrapped}/bin/Sparrow";
+
+  targetPkgs = pkgs: [
+    (lib.getLib stdenv.cc.cc) # libstdc++.so.6
+    alsa-lib
+    fontconfig
+    freetype
+    libffi
+    xorg.libX11
+    xorg.libXext
+    xorg.libXi
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libXxf86vm
+    zlib
+    cups
+    cairo
+    glib
+    gtk3
+    libGL
+    libevent
+    openssl
+    xz
+    zstd
+    scrypt
+    libseccomp
+    systemd
+    libcap
+    libusb1
+    pcsclite
   ];
 
-  sparrow-icons = stdenvNoCC.mkDerivation {
-    inherit version src;
-    pname = "sparrow-icons";
-    nativeBuildInputs = [ imagemagick ];
-
-    installPhase = ''
-      for n in 16 24 32 48 64 96 128 256; do
-        size=$n"x"$n
-        mkdir -p $out/hicolor/$size/apps
-        convert lib/Sparrow.png -resize $size $out/hicolor/$size/apps/sparrow-desktop.png
-        done;
-    '';
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out
-    ln -s ${sparrow-modules}/modules $out/lib
-    install -D -m 777 ${launcher} $out/bin/sparrow-desktop
-    substituteAllInPlace $out/bin/sparrow-desktop
-    substituteInPlace $out/bin/sparrow-desktop --subst-var-by jdkModules ${jdk-modules}
-
-    mkdir -p $out/share/icons
-    ln -s ${sparrow-icons}/hicolor $out/share/icons
-
-    mkdir -p $out/etc/udev/
-    ln -s ${sparrow-modules}/modules/com.sparrowwallet.lark/udev $out/etc/udev/rules.d
-
-    runHook postInstall
+  extraInstallCommands = ''
+    ln -sf ${sparrow-unwrapped}/share $out
+    ln -sf ${sparrow-unwrapped}/etc $out
   '';
 
-  doInstallCheck = true;
-
   meta = with lib; {
     description = "Modern desktop Bitcoin wallet application supporting most hardware wallets and built on common standards such as PSBT, with an emphasis on transparency and usability";
     homepage = "https://sparrowwallet.com";
@@ -309,6 +205,6 @@ stdenvNoCC.mkDerivation rec {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    mainProgram = "sparrow-desktop";
+    mainProgram = "sparrow";
   };
 }
