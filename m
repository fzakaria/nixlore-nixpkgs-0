From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyemu: 4 -> 5, modernize
Date: Fri, 09 Oct 2026 21:29:05 +0000
Message-ID: <572254.patch.73e4e129868b@nixpkgs.nixlore.dev>
In-Reply-To: <572254@nixpkgs.nixlore.dev>
References: <572254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572254/commits/73e4e129868bc2375052433c791ac89c5ef2fdd6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skyemu/package.nix | 45 ++++++++++++++++--------------
 1 file changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index 4d8f08daa463..14f584ff04c8 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -2,31 +2,34 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
-  ninja,
-  pkg-config,
-  curl,
-  openssl,
   SDL2,
   alsa-lib,
+  cmake,
+  copyDesktopItems,
+  curl,
   libGL,
-  libGLU,
   libx11,
-  libxi,
   libxcursor,
+  libxi,
   makeDesktopItem,
-  copyDesktopItems,
+  ninja,
+  nix-update-script,
+  openssl,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "skyemu";
-  version = "4";
+  version = "5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "skylersaleh";
     repo = "SkyEmu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rfXHOff+PG5iA19iwEij4c5aFD9XrSF1GQhIBhWzKgg=";
+    hash = "sha256-x8WWJpP16CrdFlN67HEap6m9yWdFrK76qumLGub5ODE=";
   };
 
   nativeBuildInputs = [
@@ -37,17 +40,16 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    alsa-lib
     curl
-    libGL
-    libGLU
     openssl
     SDL2
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libGL
     libx11
-    libxi
     libxcursor
+    libxi
   ];
 
   cmakeFlags = [
@@ -55,11 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "USE_SYSTEM_OPENSSL" true)
     (lib.cmakeBool "USE_SYSTEM_SDL2" true)
     (lib.cmakeBool "ENABLE_RETRO_ACHIEVEMENTS" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'set(CMAKE_OSX_ARCHITECTURES' '#set(CMAKE_OSX_ARCHITECTURES'
+  postInstall = ''
+    install -Dm444 ../src/resources/icons/icon.svg $out/share/icons/hicolor/scalable/apps/skyemu.svg
   '';
 
   desktopItems = [
@@ -76,16 +80,15 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postInstall = ''
-    install -Dm644 $src/src/resources/icons/icon.png $out/share/pixmaps/skyemu.png
-  '';
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Low level GameBoy, GameBoy Color, Game Boy Advance, and DS emulator";
     homepage = "https://github.com/skylersaleh/SkyEmu";
+    changelog = "https://github.com/skylersaleh/SkyEmu/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "SkyEmu";
-    platforms = with lib.platforms; unix ++ windows;
   };
 })
