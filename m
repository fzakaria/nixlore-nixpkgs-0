From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wordcraft: add macOS bundle
Date: Sun, 01 Nov 2026 23:41:00 +0000
Message-ID: <582006.patch.7e355e408e86@nixpkgs.nixlore.dev>
In-Reply-To: <582006@nixpkgs.nixlore.dev>
References: <582006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582006/commits/7e355e408e8641be6b432a2d8b5148266594da60
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordcraft/package.nix | 45 ++++++++++++++++++++++-----
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index 50b9c3c4012a..978edac05165 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -79,18 +79,47 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     patchelf
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    rcodesign
   ];
 
   buildInputs = [ aws-lc ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    mkdir -p $out/share/icons
-    cp -R assets/app-icon/hicolor $out/share/icons/
-    install -Dm644 packaging/linux/ai.storyteller.wordcraft.desktop \
-      $out/share/applications/ai.storyteller.wordcraft.desktop
-    install -Dm644 packaging/linux/ai.storyteller.wordcraft.mime.xml \
-      $out/share/mime/packages/ai.storyteller.wordcraft.xml
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+        mkdir -p $out/share/icons
+        cp -R assets/app-icon/hicolor $out/share/icons/
+      install -Dm644 packaging/linux/ai.storyteller.wordcraft.desktop \
+        $out/share/applications/ai.storyteller.wordcraft.desktop
+      install -Dm644 packaging/linux/ai.storyteller.wordcraft.mime.xml \
+        $out/share/mime/packages/ai.storyteller.wordcraft.xml
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP="$out/Applications/WordCraft.app"
+
+      mkdir -p $APP/Contents/{MacOS,Resources}
+
+      ln -s $out/bin/wordcraft $APP/Contents/MacOS/WordCraft
+
+      cp $NIX_BUILD_TOP/source/assets/app-icon/wordcraft.icns $APP/Contents/Resources/WordCraft.icns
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
+        "$APP/Contents/MacOS/WordCraft"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP"
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/wordcraft
