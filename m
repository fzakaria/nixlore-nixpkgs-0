From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] obs-studio-plugins: Modernise tree, add mistyttm to maintainers
Date: Mon, 07 Dec 2026 15:40:49 +0000
Message-ID: <598327.r6224360548@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327#pullrequestreview-6224360548
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please apply this diff and squash it to the modernize commit.

``` patch
diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
index 3484aa091dca..a3b5f5d9bb86 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
@@ -27,6 +27,14 @@
   # tesseract,
   # leptonica,
 }:
+let
+  httplib-src = fetchFromGitHub {
+    owner = "yhirose";
+    repo = "cpp-httplib";
+    tag = "v0.13.3";
+    hash = "sha256-ESaH0+n7ycpOKM+Mnv/UgT16UEx86eFMQDHB3RVmgBw=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "advanced-scene-switcher";
   version = "1.37.2";
@@ -41,13 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7WEQOFTuaf9TgAzArQ226AZFfVexodn+wmOF7UwvBoU=";
   };
 
-  httplib-src = fetchFromGitHub {
-    owner = "yhirose";
-    repo = "cpp-httplib";
-    tag = "v0.13.3";
-    hash = "sha256-ESaH0+n7ycpOKM+Mnv/UgT16UEx86eFMQDHB3RVmgBw=";
-  };
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -76,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   postUnpack = ''
-    cp -r ${finalAttrs.httplib-src}/* $sourceRoot/deps/cpp-httplib
+    cp -r ${httplib-src}/* $sourceRoot/deps/cpp-httplib
     cp -r ${libremidi.src}/* $sourceRoot/deps/libremidi
     chmod -R +w $sourceRoot/deps/cpp-httplib
     chmod -R +w $sourceRoot/deps/libremidi
diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
index bcd188888f1c..b0d6f942303f 100644
--- a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${ndi}/include lib/ndi
   '';
 
-  cmakeFlags = [ (lib.cmakeFeature "ENABLE_QT" "ON") ];
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_QT" true) ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
 
diff --git a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix
index 6ad58746706d..d082bfe18224 100644
--- a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix
@@ -9,14 +9,14 @@
   looking-glass-client,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "looking-glass-obs";
-  version = looking-glass-client.version;
+  inherit (looking-glass-client) version;
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  src = looking-glass-client.src;
+  inherit (looking-glass-client) src;
 
   sourceRoot = "${looking-glass-client.src.name}/obs";
 
@@ -43,4 +43,4 @@ stdenv.mkDerivation (finalAttrs: {
     # Hard coded x86_64 support
     platforms = [ "x86_64-linux" ];
   };
-})
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
index e39e7c9062e0..d8f66d60c5b5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ obs-studio ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "BUILD_OUT_OF_TREE" "On")
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
index 3d8083bdc5ca..d416c0d61c74 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
@@ -44,10 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   cmakeFlags = [
-    (lib.cmakeFeature "USE_SYSTEM_ONNXRUNTIME" "ON")
-    (lib.cmakeFeature "USE_SYSTEM_OPENCV" "ON")
-    (lib.cmakeFeature "ENABLE_FRONTEND_API" "OFF")
-    (lib.cmakeFeature "ENABLE_QT" "OFF")
+    (lib.cmakeBool "USE_SYSTEM_ONNXRUNTIME" true)
+    (lib.cmakeBool "USE_SYSTEM_OPENCV" true)
+    (lib.cmakeBool "ENABLE_FRONTEND_API" false)
+    (lib.cmakeBool "ENABLE_QT" false)
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
index 342305b32070..88c109a96ec6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ obs-studio ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "BUILD_OUT_OF_TREE" "On")
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
index abfcfbe45301..bc4bc2110d38 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
@@ -44,8 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "OBS_SOURCE" "${obs-studio.src}")
-    (lib.cmakeFeature "GLOBAL_INSTALLATION" "ON")
-    (lib.cmakeFeature "USE_SYSTEM_FLATBUFFERS_LIBS" "ON")
+    (lib.cmakeBool "GLOBAL_INSTALLATION" true)
+    (lib.cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
index e626289f7bdb..254812ae71bc 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
@@ -13,7 +13,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "obs-livesplit-one";
   version = "0.4.1";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
index 9de4bc38b547..fad4f15cae5a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "FiniteSingularity";
     repo = "obs-retro-effects";
-    tag = "${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-bqkviTA8ZjXU5d83/xxp6TNmiM/YuYImRTSneDo3SJ4=";
   };
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
index 2aae959e1dd5..16911b912da4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ obs-studio ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "BUILD_OUT_OF_TREE" "On")
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
index 8a1de9884a66..929cbf73aaa5 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=deprecated-declarations";
 
   cmakeFlags = [
-    (lib.cmakeFeature "BUILD_OUT_OF_TREE" "On")
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
index 3443c953c038..0900aec23aa1 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=deprecated-declarations" ];
 
-  cmakeFlags = [ (lib.cmakeFeature "BUILD_OUT_OF_TREE" "On") ];
+  cmakeFlags = [ (lib.cmakeBool "BUILD_OUT_OF_TREE" true) ];
 
   postInstall = ''
     rm -rf $out/{data,obs-plugins}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
index 6c5c2426cbdd..f9cde23862b7 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ obs-studio ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "BUILD_OUT_OF_TREE" "On")
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
index 1f5aecbe09ac..ec887a51be9a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
@@ -11,7 +11,6 @@ buildGoModule (finalAttrs: {
   pname = "obs-teleport";
   version = "0.8.0";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
index 99476efacae2..86f6f789a754 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   obs-studio,
   qt6,
@@ -22,6 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xN74lvvnOUmOZR2BSfHfGOzhOTbUDdzbz5RKNgtLGx0=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "qt-6.10-guiprivate.patch";
+      url = "https://github.com/exeldro/obs-transition-table/commit/eb06df8e24ce9939cd9644ba2c3932d42cb42573.patch?full_index=1";
+      hash = "sha256-ssWqKWB/p40ihNjWi3/pgspUSpFx9iQngSWyWEXLaA4=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
@@ -34,11 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "find_package(Qt6 REQUIRED Gui)" "find_package(Qt6 REQUIRED Gui GuiPrivate)"
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix
index 4fb8e1f67316..60d1e67eee1b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = lib.optionals stdenv.hostPlatform.isi686 [
     # We don't want to build the plugin for 32bit. The library integrates with
     # the 64bit plugin but it's necessary to be loaded into 32bit games.
-    (lib.cmakeFeature "BUILD_PLUGIN" "OFF")
+    (lib.cmakeBool "BUILD_PLUGIN" false)
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix
index e956c09e8d71..5c460237b15f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     description = "VNC viewer integrated into OBS Studio as a source plugin";
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix
index 12be22e1fbc9..f34e91a24173 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix
@@ -7,12 +7,11 @@
   obs-studio,
   qt6,
   websocketpp,
-  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-websocket";
-  version = "4.9.1";
+  version = "4.9.1-compat";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -38,8 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Legacy websocket 4.9.1 protocol support for OBS Studio 28 or above";
     homepage = "https://github.com/obsproject/obs-websocket";
diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
index 1728ca246d05..ab614c1eb651 100644
--- a/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wlrobs";
-  version = "0-unstable-2026-08-16";
+  version = "1.2-unstable-2026-08-16";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -56,8 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     hg clone --noupdate --quiet ${finalAttrs.meta.homepage} "$tmp/repo"
     rev=$(hg log -R "$tmp/repo" -r default -T '{node}')
     date=$(hg log -R "$tmp/repo" -r default -T '{date|shortdate}')
+    tag=$(hg log -R "$tmp/repo" -r default -T '{latesttag}')
 
-    update-source-version "''${UPDATE_NIX_ATTR_PATH:-obs-studio-plugins.wlrobs}" "0-unstable-$date" --rev="$rev"
+    update-source-version "''${UPDATE_NIX_ATTR_PATH:-obs-studio-plugins.wlrobs}" "''${tag#v}-unstable-$date" --rev="$rev"
   '';
 
   meta = {
```
