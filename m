From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundcraft: add macOS bundle
Date: Sun, 01 Nov 2026 23:38:58 +0000
Message-ID: <582004.patch.fd7a3b41114d@nixpkgs.nixlore.dev>
In-Reply-To: <582004@nixpkgs.nixlore.dev>
References: <582004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582004/commits/fd7a3b41114d94f63007fdd5d2d965ce716e0230
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundcraft/package.nix | 109 +++++++++++++++----------
 1 file changed, 66 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
index 63be1493512f..9779914cbcef 100644
--- a/pkgs/by-name/so/soundcraft/package.nix
+++ b/pkgs/by-name/so/soundcraft/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   rustc,
@@ -19,6 +20,8 @@
   vulkan-loader,
   dbus,
   versionCheckHook,
+  xcbuild,
+  rcodesign,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -35,25 +38,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-JHI2cqHfGYMn9e8QmRDt16sKc5mdIbjo/ajSnGMGpLA=";
 
-  nativeBuildInputs = [
-    pkg-config
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    alsa-lib
-    libx11
-    libxcb
-    libGL
-    libxkbcommon
-    wayland
-    # dlopened at runtime by winit/x11-dl, x11rb (dl-libxcb), xkbcommon-dl, wgpu and
-    # g-desktop-portal; the fork's libx11 also ships libX11-xcb.so.1 in the same dir.
-    libxcursor
-    libxi
-    vulkan-loader
-    dbus
-  ];
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      pkg-config
+      copyDesktopItems
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      xcbuild
+      rcodesign
+    ];
 
   # The clap-host/engine integration tests spawn a nested `cargo build` for an out-of-workspace
   # fixture cdylib and expect its artefacts at target/debug/..., which does not hold up under
@@ -67,30 +60,60 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "soundcraft-cli"
   ];
 
-  postInstall = ''
-    # Install under the hicolor theme and publish an index.theme; without one, GTK/KDE icon
-    # lookups cannot see the icons (upstream ships no index.theme).
-    install -d $out/share/icons
-    cp -r assets/app-icon/hicolor $out/share/icons
-  '';
-
-  postFixup = ''
-    patchelf --set-rpath "${
-      lib.makeLibraryPath [
-        alsa-lib
-        libx11
-        libxcb
-        libGL
-        libxkbcommon
-        wayland
-        libxcursor
-        libxi
-        vulkan-loader
-        dbus
-      ]
-    }" \
-      $out/bin/soundcraft
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Install under the hicolor theme and publish an index.theme; without one, GTK/KDE icon
+      # lookups cannot see the icons (upstream ships no index.theme).
+      install -d $out/share/icons
+      cp -r assets/app-icon/hicolor $out/share/icons
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP="$out/Applications/SoundCraft.app"
+
+      mkdir -p $APP/Contents/{MacOS,Resources}
+
+      ln -s $out/bin/soundcraft $APP/Contents/MacOS/SoundCraft
+      ln -s $out/bin/soundcraft-cli $APP/Contents/MacOS/soundcraft-cli
+
+      cp $NIX_BUILD_TOP/source/assets/app-icon/soundcraft.icns $APP/Contents/Resources/SoundCraft.icns
+      cp $NIX_BUILD_TOP/source/NOTICE $NIX_BUILD_TOP/source/ATTRIBUTION.md $APP/Contents/Resources/
+
+      sed -e "s/@VERSION@/${finalAttrs.version}/g" -e "s/@SHORT_VERSION@/${finalAttrs.version}/g" \
+        -e "s/@BUILD_SHA@/unknown}/g" \
+        "$NIX_BUILD_TOP/source/packaging/macos/Info.plist.in" >"$APP/Contents/Info.plist"
+      plutil -lint "$APP/Contents/Info.plist"
+
+      printf 'APPL????' >"$APP/Contents/PkgInfo"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP/Contents/MacOS/SoundCraft"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP"
+    '';
+
+  postFixup =
+    # dlopened at runtime by winit/x11-dl, x11rb (dl-libxcb), xkbcommon-dl, wgpu and
+    # g-desktop-portal; the fork's libx11 also ships libX11-xcb.so.1 in the same dir.
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --set-rpath "${
+        lib.makeLibraryPath [
+          alsa-lib
+          libx11
+          libxcb
+          libGL
+          libxkbcommon
+          wayland
+          libxcursor
+          libxi
+          vulkan-loader
+          dbus
+        ]
+      }" \
+        $out/bin/soundcraft
+    '';
 
   desktopItem = makeDesktopItem {
     name = "soundcraft";
