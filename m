From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfcraft: add macOS bundle
Date: Sun, 01 Nov 2026 21:49:31 +0000
Message-ID: <581963.patch.2ccba370da41@nixpkgs.nixlore.dev>
In-Reply-To: <581963@nixpkgs.nixlore.dev>
References: <581963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581963/commits/2ccba370da4143bede376e8c20a302611ea62dc4
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcraft/package.nix | 45 ++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
index f5d7316363d2..faa0cb14b213 100644
--- a/pkgs/by-name/pd/pdfcraft/package.nix
+++ b/pkgs/by-name/pd/pdfcraft/package.nix
@@ -16,6 +16,8 @@
   wayland,
   dbus,
   craft-fonts,
+  xcbuild,
+  rcodesign,
 
   nix-update-script,
 }:
@@ -79,18 +81,49 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    rcodesign
   ];
 
   # aws-lc-sys >= 0.42 is forced onto the system library by the nixpkgs crate
   # override (AWS_LC_SYS_USE_SYSTEM=1) and does not find it unless it is here.
   buildInputs = [ aws-lc ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/linux/ai.storyteller.pdfcraft.desktop \
-      $out/share/applications/ai.storyteller.pdfcraft.desktop
-    mkdir -p $out/share/icons
-    cp -R assets/app-icon/hicolor $out/share/icons/
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 packaging/linux/ai.storyteller.pdfcraft.desktop \
+        $out/share/applications/ai.storyteller.pdfcraft.desktop
+      mkdir -p $out/share/icons
+      cp -R assets/app-icon/hicolor $out/share/icons/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP="$out/Applications/PdfCraft.app"
+
+      mkdir -p $APP/Contents/{MacOS,Resources}
+
+      ln -s $out/bin/pdfcraft $out/Applications/PdfCraft.app/Contents/MacOS/PdfCraft
+      # ln -s $out/bin/pdfcraft-cli $out/Applications/PdfCraft.app/Contents/MacOS/pdfcraft-cli
+
+      cp $NIX_BUILD_TOP/source/assets/app-icon/pdfcraft.icns $APP/Contents/Resources/PdfCraft.icns
+      cp $NIX_BUILD_TOP/source/NOTICE $NIX_BUILD_TOP/source/packaging/macos/Credits.rtf $APP/Contents/Resources/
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
+        "$APP/Contents/MacOS/PdfCraft"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP"
+    '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/pdfcraft
