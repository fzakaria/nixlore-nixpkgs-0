From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] ciscoPacketTracer7: refactor, fix desktop icons
Date: Sun, 10 Aug 2025 10:37:06 +0000
Message-ID: <432489.patch.0088256fe3b0@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/0088256fe3b0237bb3e2b8e4a0616f45d8f59d2c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it is almost the same as ciscoPacketTracer8, the major difference is
the installed dependencies.
---
 .../by-name/ci/ciscoPacketTracer7/package.nix | 162 +++++++++++-------
 1 file changed, 103 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 17939dcec49d..2dc1b9a5d31c 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -1,95 +1,139 @@
 {
-  stdenv,
   lib,
-  buildFHSEnv,
-  copyDesktopItems,
+  stdenvNoCC,
+  requireFile,
+  autoPatchelfHook,
   dpkg,
+  makeWrapper,
+  alsa-lib,
+  dbus,
+  expat,
+  fontconfig,
+  glib,
+  libdrm,
+  libglvnd,
+  libpulseaudio,
+  libudev0-shim,
+  libxkbcommon,
   libxml2_13,
-  lndir,
+  libxslt,
+  nspr,
+  nss,
+  xorg,
+  buildFHSEnv,
+  copyDesktopItems,
   makeDesktopItem,
-  makeWrapper,
-  requireFile,
+  packetTracerSource ? null,
 }:
 
 let
   version = "7.3.1";
 
-  ptFiles = stdenv.mkDerivation {
-    pname = "PacketTracer7drv";
+  unwrapped = stdenvNoCC.mkDerivation {
+    pname = "ciscoPacketTracer7-unwrapped";
     inherit version;
 
-    dontUnpack = true;
-    src = requireFile {
-      name = "PacketTracer_${builtins.replaceStrings [ "." ] [ "" ] version}_amd64.deb";
-      hash = "sha256-w5gC0V3WHQC6J/uMEW2kX9hWKrS0mZZVWtZriN6s4n8=";
-      url = "https://www.netacad.com";
-    };
+    src =
+      if (packetTracerSource != null) then
+        packetTracerSource
+      else
+        requireFile {
+          name = "PacketTracer_731_amd64.deb";
+          hash = "sha256-w5gC0V3WHQC6J/uMEW2kX9hWKrS0mZZVWtZriN6s4n8=";
+          url = "https://www.netacad.com";
+        };
 
     nativeBuildInputs = [
+      autoPatchelfHook
       dpkg
       makeWrapper
     ];
 
-    installPhase = ''
+    buildInputs = [
+      alsa-lib
+      dbus
+      expat
+      fontconfig
+      glib
+      libdrm
+      libglvnd
+      libpulseaudio
+      libudev0-shim
+      libxkbcommon
+      libxml2_13
+      libxslt
+      nspr
+      nss
+    ]
+    ++ (with xorg; [
+      libICE
+      libSM
+      libX11
+      libXScrnSaver
+    ]);
+
+    unpackPhase = ''
+      runHook preUnpack
+
       dpkg-deb -x $src $out
-      makeWrapper "$out/opt/pt/bin/PacketTracer7" "$out/bin/packettracer7" \
-          --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
+      chmod 755 "$out"
+
+      runHook postUnpack
     '';
-  };
 
-  desktopItem = makeDesktopItem {
-    name = "cisco-pt7.desktop";
-    desktopName = "Cisco Packet Tracer 7";
-    icon = "${ptFiles}/opt/pt/art/app.png";
-    exec = "packettracer7 %f";
-    mimeTypes = [
-      "application/x-pkt"
-      "application/x-pka"
-      "application/x-pkz"
-    ];
+    installPhase = ''
+      runHook preInstall
+
+      makeWrapper "$out/opt/pt/bin/PacketTracer7" "$out/bin/packettracer7" \
+        --prefix LD_LIBRARY_PATH : "$out/opt/pt/bin"
+
+      runHook postInstall
+    '';
   };
 
-  fhs = buildFHSEnv {
-    pname = "packettracer7";
-    inherit version;
-    runScript = "${ptFiles}/bin/packettracer7";
-
-    targetPkgs =
-      pkgs: with pkgs; [
-        alsa-lib
-        dbus
-        expat
-        fontconfig
-        glib
-        libglvnd
-        libpulseaudio
-        libudev0-shim
-        libxkbcommon
-        libxml2_13
-        libxslt
-        nspr
-        nss
-        xorg.libICE
-        xorg.libSM
-        xorg.libX11
-        xorg.libXScrnSaver
-      ];
+  fhs-env = buildFHSEnv {
+    name = "ciscoPacketTracer7-fhs-env";
+    runScript = lib.getExe' unwrapped "packettracer7";
+    targetPkgs = _: [ libudev0-shim ];
   };
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "ciscoPacketTracer7";
   inherit version;
 
   dontUnpack = true;
 
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
   installPhase = ''
-    mkdir $out
-    ${lndir}/bin/lndir -silent ${fhs} $out
-  '';
+    runHook preInstall
+
+    mkdir -p $out/bin
+    ln -s ${fhs-env}/bin/${fhs-env.name} $out/bin/packettracer7
 
-  desktopItems = [ desktopItem ];
+    mkdir -p $out/share/icons/hicolor/48x48/apps
+    ln -s ${unwrapped}/opt/pt/art/app.png $out/share/icons/hicolor/48x48/apps/cisco-packet-tracer-7.png
+    ln -s ${unwrapped}/usr/share/icons/gnome/48x48/mimetypes $out/share/icons/hicolor/48x48/mimetypes
+    ln -s ${unwrapped}/usr/share/mime $out/share/mime
 
-  nativeBuildInputs = [ copyDesktopItems ];
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cisco-pt7.desktop";
+      desktopName = "Cisco Packet Tracer 7";
+      icon = "cisco-packet-tracer-7";
+      exec = "packettracer7 %f";
+      mimeTypes = [
+        "application/x-pkt"
+        "application/x-pka"
+        "application/x-pkz"
+      ];
+    })
+  ];
 
   meta = {
     description = "Network simulation tool from Cisco";
