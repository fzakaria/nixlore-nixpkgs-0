From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadcraft: add macOS bundle
Date: Sun, 01 Nov 2026 23:41:41 +0000
Message-ID: <582007.patch.f97066585512@nixpkgs.nixlore.dev>
In-Reply-To: <582007@nixpkgs.nixlore.dev>
References: <582007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582007/commits/f97066585512b66512d7fdf476369f0ca4220dff
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadcraft/package.nix | 41 ++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cadcraft/package.nix b/pkgs/by-name/ca/cadcraft/package.nix
index a98b4386c199..ca5e84c62a7b 100644
--- a/pkgs/by-name/ca/cadcraft/package.nix
+++ b/pkgs/by-name/ca/cadcraft/package.nix
@@ -19,6 +19,8 @@
   wayland,
   dbus,
   nix-update-script,
+  xcbuild,
+  rcodesign,
 }:
 
 let
@@ -63,6 +65,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     patchelf
     copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    rcodesign
   ];
 
   desktopItems = [
@@ -101,11 +107,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/linux/ai.storyteller.cadcraft.mime.xml $out/share/mime/packages/ai.storyteller.cadcraft.xml
-    mkdir -p $out/share/icons
-    cp -R assets/app-icon/hicolor $out/share/icons/
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/linux/ai.storyteller.cadcraft.mime.xml $out/share/mime/packages/ai.storyteller.cadcraft.xml
+      mkdir -p $out/share/icons
+      cp -R assets/app-icon/hicolor $out/share/icons/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP="$out/Applications/CADCraft.app"
+
+      mkdir -p $APP/Contents/{MacOS,Resources}
+
+      ln -s $out/bin/cadcraft $out/Applications/CADCraft.app/Contents/MacOS/CADCraft
+
+      cp $NIX_BUILD_TOP/source/assets/app-icon/cadcraft.icns $APP/Contents/Resources/CADCraft.icns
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
+        "$APP/Contents/MacOS/CADCraft"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP"
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/cadcraft
