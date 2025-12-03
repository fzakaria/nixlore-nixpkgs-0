From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparrow: 2.2.3 -> 2.4.1
Date: Wed, 03 Dec 2025 13:19:25 +0000
Message-ID: <467484.patch.e7d686d5a87d@nixpkgs.nixlore.dev>
In-Reply-To: <467484@nixpkgs.nixlore.dev>
References: <467484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467484/commits/e7d686d5a87dd399d05eaae0a948b2dbdd030989
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emmanuel Rosa <emmanuelrosa@protonmail.com>
---
 pkgs/by-name/sp/sparrow/package.nix | 400 ++++++++++------------------
 1 file changed, 148 insertions(+), 252 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 8a98dd2172ee..9d7e3f9bfbfb 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -2,21 +2,40 @@
   stdenv,
   stdenvNoCC,
   lib,
-  makeWrapper,
   fetchurl,
   makeDesktopItem,
   copyDesktopItems,
-  autoPatchelfHook,
-  zulu25,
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
+  libx11,
+  libxext,
+  libxi,
+  libxrender,
+  libxtst,
+  libxxf86vm,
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
@@ -24,11 +43,6 @@
 }:
 
 let
-  pname = "sparrow";
-  version = "2.2.3";
-
-  openjdk = zulu25.override { enableJavaFX = true; };
-
   sparrowArch =
     {
       x86_64-linux = "x86_64";
@@ -36,262 +50,144 @@ let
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
+    version = "2.4.1";
+    pname = "sparrow-unwrapped";
+    nativeBuildInputs = [
+      copyDesktopItems
+      udevCheckHook
+      imagemagick
+      gnupg
+    ];
+
+    # nixpkgs-update: no auto update
+    src = fetchurl {
+      url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrowwallet-${version}-${sparrowArch}.tar.gz";
+      hash =
+        {
+          x86_64-linux = "sha256-OrMbG6Evyf96D3N+EmvPZIK102WoYEmhw8+EF4/4RQU=";
+          aarch64-linux = "sha256-skOC5n+fOBcNK959GJfGGrDaqmp7r8AGTegp9TNwt7M=";
+        }
+        ."${stdenvNoCC.hostPlatform.system}";
+    };
+    # preUnpack is used to verify the signed upstream package.
+    # The signature is not a self-contained file.
+    # Instead the SHA256 of the package is added to a manifest file.
 
-    # nativeBuildInputs, downloadToTemp, and postFetch are used to verify the signed upstream package.
-    # The signature is not a self-contained file. Instead the SHA256 of the package is added to a manifest file.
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
+          hash = "sha256-KeRs6r3Uhc+ZVss7jQ72wlN1OoRe5Ee4vKG8t0sv6UU=";
+        };
+        manifestSignature = fetchurl {
+          url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt.asc";
+          hash = "sha256-KIaAdeJdfUGc6JTq3uH8zmFP29Y/uX52w6YJMPuA9iQ=";
+        };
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
-
-      # Delete unneeded native libs.
+    installPhase = ''
+      runHook preInstall
 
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
+      mkdir -p $out/bin
+            mkdir -p $out/etc/udev
+            mkdir -p $out/share/icons/hicolor
+            cp bin/Sparrow $out/bin/
+            cp -r lib/ $out/
+            rm $out/lib/runtime/conf/udev/README.md
 
-      ls | xargs -d " " -- echo > ../manifest.txt
-      find . | grep "\.so$" | xargs -- chmod ugo+x
-      popd
+            for n in 16 24 32 48 64 96 128 256; do
+              size=$n"x"$n
+              mkdir -p $out/share/icons/hicolor/$size/apps
+              convert lib/Sparrow.png -resize $size $out/share/icons/hicolor/$size/apps/sparrow.png
+            done;
 
-      # Replace the embedded Tor binary (which is in a Tar archive)
-      # with one from Nixpkgs.
-      gzip -c ${torWrapper}  > tor.gz
-      cp tor.gz modules/io.matthewnelson.kmp.tor.resource.exec.tor/io/matthewnelson/kmp/tor/resource/exec/tor/native/linux-libc/${sparrowArch}/tor.gz
-    '';
+            mkdir -p $out/etc/udev/
+                  ln -s $out/lib/runtime/conf/udev $out/etc/udev/rules.d
 
-    installPhase = ''
-      mkdir -p $out
-      cp manifest.txt $out/
-      cp -r modules/ $out/
+        runHook postInstall
     '';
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
+  version = sparrow-unwrapped.version;
+  runScript = "${sparrow-unwrapped}/bin/Sparrow";
+  targetPkgs = pkgs: [
+    (lib.getLib stdenv.cc.cc) # libstdc++.so.6
+    alsa-lib
+    fontconfig
+    freetype
+    libffi
+    libx11
+    libxext
+    libxi
+    libxrender
+    libxtst
+    libxxf86vm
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
-  ];
-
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
   meta = {
     description = "Modern desktop Bitcoin wallet application supporting most hardware wallets and built on common standards such as PSBT, with an emphasis on transparency and usability";
     homepage = "https://sparrowwallet.com";
@@ -307,6 +203,6 @@ stdenvNoCC.mkDerivation rec {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    mainProgram = "sparrow-desktop";
+    mainProgram = "sparrow";
   };
 }
