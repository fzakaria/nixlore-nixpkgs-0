From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] electron-mail: add darwin support
Date: Sat, 03 Jan 2026 19:28:49 +0000
Message-ID: <476676.patch.dc7ff9191df5@nixpkgs.nixlore.dev>
In-Reply-To: <476676@nixpkgs.nixlore.dev>
References: <476676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476676/commits/dc7ff9191df5ce072394f04264f88be1270105c4
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-mail/package.nix | 97 ++++++++++++++++++-----
 1 file changed, 75 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index 73fe4bc3d456..a430fb7c5a98 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -3,35 +3,35 @@
   lib,
   fetchurl,
   nix-update-script,
+  stdenvNoCC,
+  makeWrapper,
+  undmg,
 }:
 
 let
   pname = "electron-mail";
   version = "5.3.5";
 
-  src = fetchurl {
-    url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-linux-x86_64.AppImage";
-    hash = "sha256-xlDk/MwDs1DKzIx+8NyrS+yQw4u3gY5iTXvc2NWLn8s=";
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-linux-x86_64.AppImage";
+      hash = "sha256-xlDk/MwDs1DKzIx+8NyrS+yQw4u3gY5iTXvc2NWLn8s=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-mac-arm64.dmg";
+      hash = "sha256-5g/6ndODuK1OkeI2+DwYTZoDdgM+/qMYMgrFhHRPnAI=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-mac-x64.dmg";
+      hash = "sha256-qjqND/H5ng2gG+llZ1aM2ju8ITHPfMVZTzDdqN0lhnU=";
+    };
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
+  src = sources.${stdenvNoCC.hostPlatform.system};
 
-  extraPkgs = pkgs: [
-    pkgs.libsecret
-    pkgs.libappindicator-gtk3
-  ];
-
-  passthru.updateScript = nix-update-script { };
+  appimageContents = appimageTools.extract {
+    inherit src pname version;
+  };
 
   meta = {
     description = "Unofficial Election-based ProtonMail desktop client";
@@ -39,7 +39,60 @@ appimageTools.wrapType2 {
     homepage = "https://github.com/vladimiry/ElectronMail";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.princemachiavelli ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
     changelog = "https://github.com/vladimiry/ElectronMail/releases/tag/v${version}";
   };
-}
+
+  linux = appimageTools.wrapType2 {
+    inherit
+      src
+      pname
+      version
+      meta
+      ;
+
+    extraInstallCommands = ''
+      install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+
+    extraPkgs = pkgs: [
+      pkgs.libsecret
+      pkgs.libappindicator-gtk3
+    ];
+
+    passthru.updateScript = nix-update-script { };
+  };
+
+  darwin = stdenvNoCC.mkDerivation {
+    inherit
+      src
+      pname
+      version
+      meta
+      ;
+
+    sourceRoot = ".";
+    nativeBuildInputs = [
+      undmg
+      makeWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      cp -r *.app $out/Applications/
+      makeWrapper "$out/Applications/electron-mail.app/Contents/MacOS/electron-mail" $out/bin/${pname}
+
+      runHook postInstall
+    '';
+  };
+in
+if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
