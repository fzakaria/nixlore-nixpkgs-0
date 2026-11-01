From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightcraft: add macOS bundle
Date: Sun, 01 Nov 2026 23:35:46 +0000
Message-ID: <582001.patch.7b60fa903780@nixpkgs.nixlore.dev>
In-Reply-To: <582001@nixpkgs.nixlore.dev>
References: <582001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582001/commits/7b60fa9037804df667e323751f685dddfe0ce208
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightcraft/package.nix | 37 +++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightcraft/package.nix b/pkgs/by-name/li/lightcraft/package.nix
index 5f25a7106d57..02291d24e7df 100644
--- a/pkgs/by-name/li/lightcraft/package.nix
+++ b/pkgs/by-name/li/lightcraft/package.nix
@@ -15,6 +15,8 @@
   wayland,
   dbus,
   craft-fonts,
+  xcbuild,
+  rcodesign,
 
   nix-update-script,
 }:
@@ -69,6 +71,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild
+    rcodesign
   ];
 
   # Unused egui fork patches break cargo --offline.
@@ -86,9 +92,34 @@ rustPlatform.buildRustPackage (finalAttrs: {
       $out/share/applications/ai.storyteller.lightcraft.desktop
   '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/lightcraft
-  '';
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchelf --add-rpath ${lib.makeLibraryPath runtimeDeps} $out/bin/lightcraft
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      APP="$out/Applications/LightCraft.app"
+
+      mkdir -p $APP/Contents/{MacOS,Resources}
+
+      ln -s $out/bin/lightcraft $APP/Contents/MacOS/LightCraft
+
+      cp $NIX_BUILD_TOP/source/assets/app-icon/lightcraft.icns $APP/Contents/Resources/LightCraft.icns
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
+        "$APP/Contents/MacOS/LightCraft"
+      rcodesign sign \
+        --code-signature-flags runtime \
+        --entitlements-xml-file "$NIX_BUILD_TOP/source/packaging/macos/entitlements.plist" \
+        "$APP"
+    '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
