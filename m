From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arduino-ide: add darwin support
Date: Tue, 13 Oct 2026 16:54:32 +0000
Message-ID: <573664.patch.d5260ea9dd1a@nixpkgs.nixlore.dev>
In-Reply-To: <573664@nixpkgs.nixlore.dev>
References: <573664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573664/commits/d5260ea9dd1a55278c4eb3cf7c7699d01131ea41
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a Darwin derivation to arduino-ide that uses the macOS binaries
from the Arduino GitHub releases, like what the Linux AppImage does.
---
 pkgs/by-name/ar/arduino-ide/package.nix | 103 +++++++++++++++++++-----
 1 file changed, 83 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index 8494a6b2d2ab..d152d764221b 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -2,37 +2,100 @@
   appimageTools,
   fetchurl,
   lib,
+  makeBinaryWrapper,
   python3,
+  stdenvNoCC,
+  unzip,
 }:
 
-appimageTools.wrapType2 (finalAttrs: {
+let
   pname = "arduino-ide";
   version = "2.3.10";
-  src = fetchurl {
-    url = "https://github.com/arduino/arduino-ide/releases/download/${finalAttrs.version}/arduino-ide_${finalAttrs.version}_Linux_64bit.AppImage";
-    hash = "sha256-echZChdEwiDXLL7Q6pHG4qf0WUKSaZsvszZOvXE81WY=";
-  };
 
-  extraInstallCommands = ''
-    install -Dm444 ${finalAttrs.contents}/arduino-ide.desktop -t $out/share/applications/
-    install -Dm444 ${finalAttrs.contents}/arduino-ide.png -t $out/share/icons/hicolor/512x512/apps
-    substituteInPlace $out/share/applications/arduino-ide.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=arduino-ide %U'
-  '';
+  inherit (stdenvNoCC.hostPlatform) system;
 
-  extraPkgs = pkgs: [
-    pkgs.libsecret
-    (python3.withPackages (ps: [
-      ps.pyserial # for esptool
-    ]))
-  ];
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = "https://github.com/arduino/arduino-ide/releases/download/${version}/arduino-ide_${version}_Linux_64bit.AppImage";
+        hash = "sha256-echZChdEwiDXLL7Q6pHG4qf0WUKSaZsvszZOvXE81WY=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "https://github.com/arduino/arduino-ide/releases/download/${version}/arduino-ide_${version}_macOS_arm64.zip";
+        hash = "sha256-GU2Vlv93kAhCrA3UHgfARv5ZtHU/IZaZb0OrLiKRZ90=";
+      };
+    }
+    .${system} or (throw "arduino-ide: ${system} is unsupported.");
 
   meta = {
     description = "Open-source electronics prototyping platform";
     homepage = "https://www.arduino.cc/en/software";
-    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
     license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "arduino-ide";
-    maintainers = with lib.maintainers; [ clerie ];
-    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      clerie
+      MysteryBlokHed
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
   };
-})
+
+  linux = appimageTools.wrapType2 (finalAttrs: {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    extraInstallCommands = ''
+      install -Dm444 ${finalAttrs.contents}/arduino-ide.desktop -t $out/share/applications/
+      install -Dm444 ${finalAttrs.contents}/arduino-ide.png -t $out/share/icons/hicolor/512x512/apps
+      substituteInPlace $out/share/applications/arduino-ide.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=arduino-ide %U'
+    '';
+
+    extraPkgs = pkgs: [
+      pkgs.libsecret
+      (python3.withPackages (ps: [
+        ps.pyserial # for esptool
+      ]))
+    ];
+  });
+
+  darwin = stdenvNoCC.mkDerivation (finalAttrs: {
+    inherit
+      pname
+      version
+      src
+      ;
+
+    meta = meta // {
+      mainDarwinApp = "Arduino IDE.app";
+    };
+
+    nativeBuildInputs = [
+      makeBinaryWrapper
+      unzip
+    ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications $out/bin
+      cp -R 'Arduino IDE.app' $out/Applications/
+      makeWrapper "$out/Applications/Arduino IDE.app/Contents/MacOS/Arduino IDE" "$out/bin/${finalAttrs.meta.mainProgram}"
+
+      runHook postInstall
+    '';
+
+    # Avoid invalidating signature
+    dontFixup = true;
+  });
+in
+if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
