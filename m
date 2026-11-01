From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photocraft: add macOS bundle
Date: Sun, 01 Nov 2026 22:24:21 +0000
Message-ID: <581977.patch.bd63c0385a0d@nixpkgs.nixlore.dev>
In-Reply-To: <581977@nixpkgs.nixlore.dev>
References: <581977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581977/commits/bd63c0385a0d71a023feeb598df35c6624194ba5
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 48 +++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index f249e6238194..a6b4665b7ddc 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -17,6 +17,8 @@
   vulkan-loader,
   wayland,
   nix-update-script,
+  xcbuild,
+  rcodesign,
 }:
 
 let
@@ -76,6 +78,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    rcodesign
   ];
 
   # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
@@ -83,14 +89,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/linux/ai.storyteller.photocraft.desktop \
-      $out/share/applications/ai.storyteller.photocraft.desktop
-    install -Dm644 packaging/linux/ai.storyteller.photocraft.mime.xml \
-      $out/share/mime/packages/ai.storyteller.photocraft.xml
-    mkdir -p $out/share/icons
-    cp -R assets/app-icon/hicolor $out/share/icons/
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/linux/ai.storyteller.photocraft.desktop \
+        $out/share/applications/ai.storyteller.photocraft.desktop
+      install -Dm644 packaging/linux/ai.storyteller.photocraft.mime.xml \
+        $out/share/mime/packages/ai.storyteller.photocraft.xml
+      mkdir -p $out/share/icons
+      cp -R assets/app-icon/hicolor $out/share/icons/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP="$out/Applications/PhotoCraft.app"
+
+      mkdir -p $APP/Contents/{MacOS,Resources}
+
+      ln -s $out/bin/photocraft $out/Applications/PhotoCraft.app/Contents/MacOS/PhotoCraft
+
+      cp $NIX_BUILD_TOP/source/assets/app-icon/photocraft.icns $APP/Contents/Resources/PhotoCraft.icns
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
+        "$APP/Contents/MacOS/PhotoCraft"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP"
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/photocraft
