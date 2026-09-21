From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] golden-cheetah-bin: refactor and cleanup
Date: Mon, 21 Sep 2026 20:48:46 +0000
Message-ID: <565645.patch.fb654b6d0279@nixpkgs.nixlore.dev>
In-Reply-To: <565645@nixpkgs.nixlore.dev>
References: <565645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565645/commits/fb654b6d0279ec88eefc581411438724dfae1ddb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes auto updating.
---
 pkgs/by-name/go/golden-cheetah-bin/darwin.nix | 44 ----------
 pkgs/by-name/go/golden-cheetah-bin/linux.nix  | 45 ----------
 .../by-name/go/golden-cheetah-bin/package.nix | 86 ++++++++++++++++---
 3 files changed, 76 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/by-name/go/golden-cheetah-bin/darwin.nix
 delete mode 100644 pkgs/by-name/go/golden-cheetah-bin/linux.nix

diff --git a/pkgs/by-name/go/golden-cheetah-bin/darwin.nix b/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
deleted file mode 100644
index 082439e61478..000000000000
--- a/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  fetchurl,
-  stdenv,
-  makeWrapper,
-  undmg,
-  pname,
-  commonMeta,
-  version,
-}:
-
-stdenv.mkDerivation {
-  inherit
-    pname
-    version
-    ;
-
-  src = fetchurl {
-    url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.dmg";
-    hash = "sha256-AA9J3wyz2huLSGVvjA/st1kb6aDT6uQA1Ut21S1GU2M=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    undmg
-  ];
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/Applications/GoldenCheetah.app"
-    cp -r * "$out/Applications/GoldenCheetah.app/"
-    makeWrapper "$out/Applications/GoldenCheetah.app/Contents/MacOS/GoldenCheetah" "$out/bin/GoldenCheetah"
-    runHook postInstall
-  '';
-  meta = {
-    inherit (commonMeta)
-      description
-      platforms
-      maintainers
-      license
-      sourceProvenance
-      ;
-  };
-}
diff --git a/pkgs/by-name/go/golden-cheetah-bin/linux.nix b/pkgs/by-name/go/golden-cheetah-bin/linux.nix
deleted file mode 100644
index ef8c7063c4f1..000000000000
--- a/pkgs/by-name/go/golden-cheetah-bin/linux.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  appimageTools,
-  fetchurl,
-  pname,
-  commonMeta,
-  version,
-}:
-
-appimageTools.wrapType2 rec {
-  inherit
-    pname
-    version
-    ;
-  src = fetchurl {
-    url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.AppImage";
-    hash = "sha256-teWMDChmC2oWG3UJWTtHVXzIzi2khdkzMkMDFTTI6w8=";
-  };
-
-  extraPkgs = pkgs: [
-    pkgs.R
-    pkgs.zlib
-    pkgs.libusb-compat-0_1
-  ];
-
-  appimageContents = appimageTools.extract { inherit pname src version; };
-
-  extraInstallCommands = ''
-    mv $out/bin/${pname} $out/bin/GoldenCheetah
-    mkdir -p $out/share/applications
-    mkdir -p $out/share/icons/hicolor/512x512/apps
-    cp ${appimageContents}/GoldenCheetah.desktop $out/share/applications/
-    substituteInPlace $out/share/applications/GoldenCheetah.desktop --replace-fail \
-      "Exec=GoldenCheetah" "Exec=env QT_PLUGIN_PATH= GoldenCheetah"
-    cp ${appimageContents}/gc.png $out/share/icons/hicolor/512x512/apps/
-  '';
-  meta = {
-    inherit (commonMeta)
-      description
-      platforms
-      maintainers
-      license
-      sourceProvenance
-      ;
-  };
-}
diff --git a/pkgs/by-name/go/golden-cheetah-bin/package.nix b/pkgs/by-name/go/golden-cheetah-bin/package.nix
index c3b8399f43da..51bef9065ab2 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/package.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/package.nix
@@ -1,15 +1,21 @@
 {
   lib,
   stdenv,
-  callPackage,
+  appimageTools,
+  nix-update-script,
+  fetchurl,
+  makeWrapper,
+  undmg,
 }:
 
 let
   pname = "golden-cheetah";
   version = "3.7";
 
-  commonMeta = {
+  meta = {
     description = "Performance software for cyclists, runners and triathletes. This version includes the API Tokens for e.g. Strava";
+    homepage = "https://github.com/GoldenCheetah/GoldenCheetah";
+    changelog = "https://github.com/GoldenCheetah/GoldenCheetah/releases/tag/v${version}";
     platforms = [
       "x86_64-linux"
       "aarch64-darwin"
@@ -21,16 +27,76 @@ let
     license = lib.licenses.gpl2Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-in
 
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix {
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=https://github.com/GoldenCheetah/GoldenCheetah"
+        "--version-regex=v([0-9\\.]*)"
+      ]
+      ++ (if stdenv.hostPlatform.isDarwin then [ "--subpackage=linux" ] else [ "--subpackage=darwin" ]);
+    };
+    inherit darwin linux;
+  };
+
+  darwin = stdenv.mkDerivation {
     inherit
-      stdenv
       pname
-      commonMeta
       version
+      meta
+      passthru
       ;
-  }
-else
-  callPackage ./linux.nix { inherit pname commonMeta version; }
+
+    src = fetchurl {
+      url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.dmg";
+      hash = "sha256-AA9J3wyz2huLSGVvjA/st1kb6aDT6uQA1Ut21S1GU2M=";
+    };
+
+    nativeBuildInputs = [
+      makeWrapper
+      undmg
+    ];
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p "$out/Applications/GoldenCheetah.app"
+      cp -r * "$out/Applications/GoldenCheetah.app/"
+      makeWrapper "$out/Applications/GoldenCheetah.app/Contents/MacOS/GoldenCheetah" "$out/bin/GoldenCheetah"
+      runHook postInstall
+    '';
+  };
+  linux = appimageTools.wrapType2 (finalAttrs: {
+    inherit
+      pname
+      version
+      meta
+      passthru
+      ;
+
+    src = fetchurl {
+      url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.AppImage";
+      hash = "sha256-teWMDChmC2oWG3UJWTtHVXzIzi2khdkzMkMDFTTI6w8=";
+    };
+
+    extraPkgs = pkgs: [
+      pkgs.R
+      pkgs.zlib
+      pkgs.libusb-compat-0_1
+    ];
+
+    appimageContents = appimageTools.extract { inherit (finalAttrs) pname src version; };
+
+    extraInstallCommands = ''
+      mv $out/bin/${pname} $out/bin/GoldenCheetah
+      mkdir -p $out/share/applications
+      mkdir -p $out/share/icons/hicolor/512x512/apps
+      cp ${finalAttrs.appimageContents}/GoldenCheetah.desktop $out/share/applications/
+      substituteInPlace $out/share/applications/GoldenCheetah.desktop --replace-fail \
+        "Exec=GoldenCheetah" "Exec=env QT_PLUGIN_PATH= GoldenCheetah"
+      cp ${finalAttrs.appimageContents}/gc.png $out/share/icons/hicolor/512x512/apps/
+    '';
+  });
+in
+
+if stdenv.hostPlatform.isDarwin then darwin else linux
