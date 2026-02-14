From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Sat, 14 Feb 2026 07:00:19 +0000
Message-ID: <490318.patch.c42f9c782f04@nixpkgs.nixlore.dev>
In-Reply-To: <490318@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318/commits/c42f9c782f04581f88877a49d94e7bcb0e8f03db
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtmultimedia/default.nix     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 0b29cd3b5e4e..958783015cd6 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -19,17 +19,22 @@
   libva,
   libpulseaudio,
   pipewire,
+  libsysprof-capture,
   wayland,
   libxrandr,
+  openssl,
   elfutils,
   libunwind,
   orc,
   pkgsBuildBuild,
+  replaceVars,
 }:
 
 qtModule {
   pname = "qtmultimedia";
+
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     ffmpeg
   ]
@@ -44,8 +49,10 @@ qtModule {
     wayland
     libxrandr
     libva
+    libsysprof-capture
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [ elfutils ];
+
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
@@ -67,6 +74,22 @@ qtModule {
     ./windows-resolve-function-name.patch
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf $out/lib/libQt6Multimedia.so \
+      --add-rpath ${
+        lib.makeLibraryPath [
+          pipewire
+          libva
+          openssl
+        ]
+      } \
+      --add-needed "libpipewire-0.3.so.0" \
+      --add-needed "libva.so.2" \
+      --add-needed "libva-drm.so.2" \
+      --add-needed "libva-x11.so.2" \
+      --add-needed "libssl.so"
+  '';
+
   cmakeFlags = [
     "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
     "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
