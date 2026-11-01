From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcraft: add macOS bundle
Date: Sun, 01 Nov 2026 23:40:10 +0000
Message-ID: <582005.patch.91f59ccee5cc@nixpkgs.nixlore.dev>
In-Reply-To: <582005@nixpkgs.nixlore.dev>
References: <582005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582005/commits/91f59ccee5cc9c74904f18061b2d45ce31f55238
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcraft/package.nix | 48 ++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
index dc32d4ecbcf0..7879dbcf73e3 100644
--- a/pkgs/by-name/ve/vectorcraft/package.nix
+++ b/pkgs/by-name/ve/vectorcraft/package.nix
@@ -16,6 +16,8 @@
   wayland,
   dbus,
   craft-fonts,
+  xcbuild,
+  rcodesign,
 
   nix-update-script,
 }:
@@ -66,6 +68,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    rcodesign
   ];
 
   # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
@@ -73,14 +79,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/linux/ai.storyteller.vectorcraft.desktop \
-      $out/share/applications/ai.storyteller.vectorcraft.desktop
-    install -Dm644 packaging/linux/ai.storyteller.vectorcraft.mime.xml \
-      $out/share/mime/packages/ai.storyteller.vectorcraft.xml
-    mkdir -p $out/share/icons
-    cp -R assets/app-icon/hicolor $out/share/icons/
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/linux/ai.storyteller.vectorcraft.desktop \
+        $out/share/applications/ai.storyteller.vectorcraft.desktop
+      install -Dm644 packaging/linux/ai.storyteller.vectorcraft.mime.xml \
+        $out/share/mime/packages/ai.storyteller.vectorcraft.xml
+      mkdir -p $out/share/icons
+      cp -R assets/app-icon/hicolor $out/share/icons/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+        APP="$out/Applications/VectorCraft.app"
+
+      mkdir -p $APP/Contents/{MacOS,Resources}
+
+      ln -s $out/bin/vectorcraft $APP/Contents/MacOS/VectorCraft
+
+      cp $NIX_BUILD_TOP/source/assets/app-icon/vectorcraft.icns $APP/Contents/Resources/VectorCraft.icns
+      cp $NIX_BUILD_TOP/source/NOTICE $APP/Contents/Resources/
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
+        "$APP/Contents/MacOS/VectorCraft"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP"
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/vectorcraft
