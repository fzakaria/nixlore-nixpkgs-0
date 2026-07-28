From: "gbhu753" <gbhu753@aucklanduni.ac.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: add aarch64-darwin support
Date: Tue, 28 Jul 2026 12:10:30 +0000
Message-ID: <546651.patch.0b9cb6246201@nixpkgs.nixlore.dev>
In-Reply-To: <546651@nixpkgs.nixlore.dev>
References: <546651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546651/commits/0b9cb62462019f8c632d5f0c9fff1da5454a6c74
X-GitHub-Login: GBHU753
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 51 ++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 07305a7859d3..7c3520632e41 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -1,4 +1,5 @@
 {
+  apple-sdk,
   cmake,
   cmark-gfm,
   coreutils,
@@ -15,10 +16,12 @@
   pkg-config,
   qt6,
   stdenv,
+  swift,
   wayland,
   libxml2,
   udevCheckHook,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
   version = "0.23.2";
@@ -45,7 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
     "VICINAE_PROVENANCE" = "nix";
     "INSTALL_NODE_MODULES" = "OFF";
     "INSTALL_BROWSER_NATIVE_HOST" = "OFF";
+    "USE_SYSTEM_CMARK_GFM" = "ON";
     "USE_SYSTEM_GLAZE" = "ON";
+    "USE_SYSTEM_KF6" = "ON";
+    "USE_SYSTEM_QT_KEYCHAIN" = "ON";
+    "BUNDLE_SOULVER_CORE" = "OFF";
     "CMAKE_INSTALL_PREFIX" = placeholder "out";
     "CMAKE_INSTALL_DATAROOTDIR" = "share";
     "CMAKE_INSTALL_BINDIR" = "bin";
@@ -60,22 +67,34 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pkg-config
     qt6.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    qt6.qttools
+    swift
   ];
 
   buildInputs = [
     cmark-gfm
     glaze
-    kdePackages.layer-shell-qt
     kdePackages.qtkeychain
     kdePackages.syntax-highlighting
     libqalculate
     minizip
     nodejs
     qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtimageformats
     qt6.qtsvg
+    qt6.qtshadertools
+    libxml2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    kdePackages.layer-shell-qt
     qt6.qtwayland
     wayland
-    libxml2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
   ];
 
   postPatch = ''
@@ -98,14 +117,28 @@ stdenv.mkDerivation (finalAttrs: {
     }"
   ];
 
-  postFixup = ''
-    substituteInPlace $out/share/systemd/user/vicinae.service \
-      --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"\
-      --replace-fail "ExecStart=vicinae" "ExecStart=$out/bin/vicinae"
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    app=$out/Applications/Vicinae.app
+    install -Dm755 bin/vicinae-server "$app/Contents/MacOS/Vicinae"
+    install -Dm755 bin/vicinae "$app/Contents/MacOS/vicinae-cli"
+    install -Dm644 Info.plist "$app/Contents/Info.plist"
+    install -Dm644 ../extra/vicinae.icns "$app/Contents/Resources/vicinae.icns"
+    cp -r ../extra/themes "$app/Contents/Resources/themes"
+    rm -f "$out/bin/vicinae"
   '';
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ udevCheckHook ];
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace $out/share/systemd/user/vicinae.service \
+        --replace-fail "/bin/kill" "${lib.getExe' coreutils "kill"}"\
+        --replace-fail "ExecStart=vicinae" "ExecStart=$out/bin/vicinae"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      ln -s ../Applications/Vicinae.app/Contents/MacOS/vicinae-cli "$out/bin/vicinae"
+    '';
+
+  doInstallCheck = stdenv.hostPlatform.isLinux;
+  nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ udevCheckHook ];
 
   passthru.updateScript = ./update.sh;
 
@@ -114,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/vicinaehq/vicinae";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ zstg ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "vicinae";
   };
 })
