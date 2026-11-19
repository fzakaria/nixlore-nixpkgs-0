From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poptracker: 0.35.4 -> 0.36.0
Date: Thu, 19 Nov 2026 15:09:24 +0000
Message-ID: <590491.patch.f4213be60175@nixpkgs.nixlore.dev>
In-Reply-To: <590491@nixpkgs.nixlore.dev>
References: <590491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590491/commits/f4213be601753f1cb55e9fac178be60ef44f998c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/poptracker/assets-path.diff | 12 ----
 pkgs/by-name/po/poptracker/package.nix      | 72 +++++++++++++--------
 2 files changed, 45 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/po/poptracker/assets-path.diff

diff --git a/pkgs/by-name/po/poptracker/assets-path.diff b/pkgs/by-name/po/poptracker/assets-path.diff
deleted file mode 100644
index 7312b407a26f..000000000000
--- a/pkgs/by-name/po/poptracker/assets-path.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/poptracker.cpp b/src/poptracker.cpp
-index dbf477b..6ccfac2 100644
---- a/src/poptracker.cpp
-+++ b/src/poptracker.cpp
-@@ -217,6 +217,7 @@ PopTracker::PopTracker(int argc, char** argv, bool cli, const json& args)
-         Pack::addOverrideSearchPath(os_pathcat(appPath, "user-override")); // portable/system overrides
-         Assets::addSearchPath(os_pathcat(appPath, "assets")); // system assets
-     }
-+    Assets::addSearchPath("@assets@");
- 
-     _asio = new asio::io_service();
-     HTTP::certfile = asset("cacert.pem"); // https://curl.se/docs/caextract.html
diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
index 785600fef30a..f5d4e028df7f 100644
--- a/pkgs/by-name/po/poptracker/package.nix
+++ b/pkgs/by-name/po/poptracker/package.nix
@@ -3,47 +3,46 @@
   stdenv,
   fetchFromGitHub,
   cacert,
-  util-linux,
   SDL2,
   SDL2_ttf,
   SDL2_image,
+  gtest,
   libx11,
   openssl,
   zlib,
   which,
   kdePackages,
-  makeWrapper,
+  makeBinaryWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  meson,
+  ninja,
+  pkg-config,
   nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "poptracker";
-  version = "0.35.4";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "black-sliver";
     repo = "PopTracker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ilnBVwzd/tdolchgjz5EsMou7fMWT0xU/gTC+HBnDjU=";
+    hash = "sha256-1zLWY+/qQ8/YH/Ts6HqgyRuQWmW03S1ruxI3ZDtUBtY=";
     fetchSubmodules = true;
   };
 
   passthru.updateScript = nix-update-script { };
 
-  patches = [ ./assets-path.diff ];
-
-  postPatch = ''
-    substituteInPlace src/poptracker.cpp --replace "@assets@" "$out/share/poptracker/"
-  '';
-
-  enableParallelBuilding = true;
-
   nativeBuildInputs = [
-    util-linux
-    makeWrapper
     copyDesktopItems
+    makeBinaryWrapper
+    meson
+    ninja
+    pkg-config
   ];
 
   buildInputs = [
@@ -55,18 +54,38 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  buildFlags = [
-    "native"
-    "CONF=RELEASE"
-    "VERSION=v${finalAttrs.version}"
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    # LTO objects in the bundled static liblua are not indexed by the plain `ar` meson uses here
+    (lib.mesonBool "auto-lto" false)
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -m555 -Dt $out/bin build/*/poptracker
-    install -m444 -Dt $out/share/poptracker assets/*
-    rm $out/share/poptracker/cacert.pem
-    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/poptracker/cacert.pem
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  checkInputs = [ gtest ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  env.GTEST_FILTER =
+    "-"
+    + lib.concatStringsSep ":" [
+      # Require network access
+      "HTTP.SyncGet200"
+      "HTTP.GetCached*Redirect"
+      # SDL2_image uses the stb_image backend in nixpkgs, which can't load this JPEG and
+      # accepts these corrupt PNGs
+      "GoodImageFiles/GoodImageFileSuite.*/jpeg_jpg"
+      "BadImageFiles/BadImageFileSuite.LoadImage/corrupt1_png"
+      "BadImageFiles/BadImageFileSuite.LoadImage/corrupt3_png"
+    ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  postInstall = ''
+    ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/poptracker/assets/cacert.pem
     wrapProgram $out/bin/poptracker --prefix PATH : ${
       lib.makeBinPath [
         which
@@ -74,9 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     }
     mkdir -p $out/share/icons/hicolor/{64x64,512x512}/apps
-    ln -s $out/share/poptracker/icon.png  $out/share/icons/hicolor/64x64/apps/poptracker.png
-    ln -s $out/share/poptracker/icon512.png  $out/share/icons/hicolor/512x512/apps/poptracker.png
-    runHook postInstall
+    ln -s $out/share/poptracker/assets/icon.png $out/share/icons/hicolor/64x64/apps/poptracker.png
+    ln -s $out/share/poptracker/assets/icon512.png $out/share/icons/hicolor/512x512/apps/poptracker.png
   '';
 
   desktopItems = [
