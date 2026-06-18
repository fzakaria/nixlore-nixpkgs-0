From: "imcvampire" <anhnq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mouser: darwin build is fixed
Date: Thu, 18 Jun 2026 12:09:19 +0000
Message-ID: <532957.patch.6e618e63104b@nixpkgs.nixlore.dev>
In-Reply-To: <532957@nixpkgs.nixlore.dev>
References: <532957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532957/commits/6e618e63104b918765697cdc3f968d5fbbaabf32
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mouser/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/by-name/mo/mouser/package.nix b/pkgs/by-name/mo/mouser/package.nix
index 8c32ba61577e..fd74ae98cb08 100644
--- a/pkgs/by-name/mo/mouser/package.nix
+++ b/pkgs/by-name/mo/mouser/package.nix
@@ -39,6 +39,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
       [
         evdev
       ]
+    )
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with python3Packages;
+      [
+        pyobjc-core
+        pyobjc-framework-Cocoa
+        pyobjc-framework-Quartz
+      ]
     );
 
   installPhase = ''
@@ -52,6 +60,31 @@ python3Packages.buildPythonApplication (finalAttrs: {
     install -Dm444 packaging/linux/69-mouser-logitech.rules \
       -t $out/lib/udev/rules.d
   ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    appBundle="$out/Applications/Mouser.app"
+    mkdir -p "$appBundle/Contents/MacOS" "$appBundle/Contents/Resources"
+    install -Dm644 images/AppIcon.icns "$appBundle/Contents/Resources/AppIcon.icns"
+
+    cat > "$appBundle/Contents/Info.plist" <<'EOF'
+    <?xml version="1.0" encoding="UTF-8"?>
+    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
+    <plist version="1.0">
+    <dict>
+      <key>CFBundleName</key><string>Mouser</string>
+      <key>CFBundleDisplayName</key><string>Mouser</string>
+      <key>CFBundleExecutable</key><string>Mouser</string>
+      <key>CFBundleIdentifier</key><string>io.github.tombadash.mouser</string>
+      <key>CFBundleIconFile</key><string>AppIcon</string>
+      <key>CFBundleShortVersionString</key><string>${finalAttrs.version}</string>
+      <key>CFBundleVersion</key><string>${finalAttrs.version}</string>
+      <key>CFBundlePackageType</key><string>APPL</string>
+      <key>NSHighResolutionCapable</key><true/>
+      <key>LSUIElement</key><true/>
+      <key>LSMinimumSystemVersion</key><string>12.0</string>
+    </dict>
+    </plist>
+    EOF
+  ''
   + ''
     runHook postInstall
   '';
@@ -70,6 +103,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ''
   + ''
     --add-flags "$out/share/mouser/main_qml.py"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeWrapper $out/bin/mouser $out/Applications/Mouser.app/Contents/MacOS/Mouser
   '';
 
   desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
