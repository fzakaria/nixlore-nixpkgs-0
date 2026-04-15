From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] decent-sampler: refactor code to simplify updating
Date: Wed, 15 Apr 2026 20:16:58 +0000
Message-ID: <510404.patch.5554346af597@nixpkgs.nixlore.dev>
In-Reply-To: <510404@nixpkgs.nixlore.dev>
References: <510404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510404/commits/5554346af59732d8c0ad7f3c701ebca0a1601914
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decent-sampler/package.nix | 102 +++++++++++----------
 1 file changed, 53 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 123780cb2650..8eeb4e8e2a7f 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   makeDesktopItem,
   copyDesktopItems,
+  makeWrapper,
   buildFHSEnv,
   alsa-lib,
   alsa-plugins,
@@ -14,73 +15,76 @@
   expat,
 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "decent-sampler";
   version = "1.18.1";
 
+  src = fetchzip {
+    # Download page: https://store.decentsamples.com/downloads/decent-sampler/versions
+    url = "https://cdn.decentsamples.com/production/builds/ds/${version}/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
+    hash = "sha256-wL9L4I2iw9r3r69TOr37XXEs3iECMuNGX9Ez63P/f8w=";
+  };
+
   icon = fetchurl {
     url = "https://www.decentsamples.com/wp-content/uploads/2018/09/cropped-Favicon_512x512.png";
     hash = "sha256-EXjaHrlXY0HU2EGTrActNbltIiqTLfdkFgP7FXoLzrM=";
   };
 
-  decent-sampler = stdenv.mkDerivation {
-    inherit pname version;
-
-    src = fetchzip {
-      # Download page: https://store.decentsamples.com/downloads/decent-sampler/versions
-      url = "https://cdn.decentsamples.com/production/builds/ds/${version}/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
-      hash = "sha256-wL9L4I2iw9r3r69TOr37XXEs3iECMuNGX9Ez63P/f8w=";
-    };
-
-    nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
 
-    desktopItems = [
-      (makeDesktopItem {
-        type = "Application";
-        name = "decent-sampler";
-        desktopName = "Decent Sampler";
-        comment = "DecentSampler player";
-        icon = "decent-sampler";
-        exec = "decent-sampler";
-        categories = [
-          "Audio"
-          "AudioVideo"
-        ];
-      })
-    ];
+  desktopItems = [
+    (makeDesktopItem {
+      type = "Application";
+      name = "decent-sampler";
+      desktopName = "Decent Sampler";
+      comment = "DecentSampler player";
+      icon = "decent-sampler";
+      exec = "decent-sampler";
+      categories = [
+        "Audio"
+        "AudioVideo"
+      ];
+    })
+  ];
 
-    installPhase = ''
-      runHook preInstall
+  fhsEnv = buildFHSEnv {
+    pname = "${pname}-fhs-env";
+    inherit version;
 
-      install -Dm755 DecentSampler $out/bin/decent-sampler
-      install -Dm755 DecentSampler.so -t $out/lib/vst
-      install -d "$out/lib/vst3" && cp -r "DecentSampler.vst3" $out/lib/vst3
-      install -Dm444 ${icon} $out/share/icons/hicolor/512x512/apps/decent-sampler.png
+    runScript = "";
 
-      runHook postInstall
-    '';
+    targetPkgs = pkgs: [
+      alsa-lib
+      alsa-plugins
+      freetype
+      nghttp2
+      libx11
+      expat
+    ];
   };
 
-in
+  dontConfigure = true;
+  dontBuild = true;
 
-buildFHSEnv {
-  inherit (decent-sampler) pname version;
+  installPhase = ''
+    runHook preInstall
 
-  targetPkgs = pkgs: [
-    alsa-lib
-    alsa-plugins
-    decent-sampler
-    freetype
-    nghttp2
-    libx11
-    expat
-  ];
+    mkdir -p $out/bin $out/lib/vst $out/lib/vst3 $out/share/icons/hicolor/512x512/apps
+
+    install -Dm755 DecentSampler $out/libexec/decent-sampler
+    install -Dm755 DecentSampler.so -t $out/lib/vst
+    cp -r DecentSampler.vst3 $out/lib/vst3
+    install -Dm444 ${icon} $out/share/icons/hicolor/512x512/apps/decent-sampler.png
 
-  runScript = "decent-sampler";
+    # Wrapper to run inside FHS env
+    makeWrapper ${fhsEnv}/bin/${pname}-fhs-env $out/bin/decent-sampler \
+      --add-flags $out/libexec/decent-sampler \
+      --argv0 decent-sampler
 
-  extraInstallCommands = ''
-    cp -r ${decent-sampler}/lib $out/lib
-    cp -r ${decent-sampler}/share $out/share
+    runHook postInstall
   '';
 
   meta = {
