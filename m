From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: add desktop icons, minor improvements
Date: Wed, 29 Jul 2026 21:02:28 +0000
Message-ID: <547206.patch.b69339883e48@nixpkgs.nixlore.dev>
In-Reply-To: <547206@nixpkgs.nixlore.dev>
References: <547206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547206/commits/b69339883e48382e6269342838aaddba367fc168
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 34 ++++++++++++++-----------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 78002cb4e443..43319773ce13 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -7,6 +7,7 @@
   electron,
   copyDesktopItems,
   grpc-tools,
+  librsvg,
   makeBinaryWrapper,
   versionCheckHook,
   makeDesktopItem,
@@ -33,6 +34,7 @@ buildNpmPackage (finalAttrs: {
   nativeBuildInputs = [
     copyDesktopItems
     grpc-tools
+    librsvg
     makeBinaryWrapper
   ];
 
@@ -63,14 +65,18 @@ buildNpmPackage (finalAttrs: {
   npmWorkspace = "mullvad-vpn";
   npmBuildScript = "pack:linux";
 
-  # Mullvad currently depends on iproute2 being available at runtime to
-  # set the userspace routing for certain obfuscation types.
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/share/mullvad-vpn/
     cp -r ../dist/*-unpacked/{locales,resources{,.pak}} $out/share/mullvad-vpn/
-    cp ../graphics/icon{-square.svg,.svg} $out/share/mullvad-vpn/resources/
+    cp ../graphics/icon{-square,}.svg $out/share/mullvad-vpn/resources/
+
+    install -D ../graphics/icon.svg $out/share/icons/hicolor/scalable/apps/mullvad-vpn.svg
+    for size in 16 32 48 64 128 256 512 1024; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+      rsvg-convert -o $out/share/icons/hicolor/''${size}x''${size}/apps/mullvad-vpn.png -w $size -h $size ../graphics/icon.svg
+    done
 
     makeWrapper ${lib.getExe electron} $out/bin/mullvad-vpn \
         --add-flags $out/share/mullvad-vpn/resources/app.asar \
@@ -95,18 +101,16 @@ buildNpmPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "mullvad-vpn";
-      categories = [ "Network" ];
-      comment = "Mullvad VPN client";
-      desktopName = "Mullvad VPN";
-      exec = "mullvad-vpn";
-      icon = "mullvad-vpn";
-      startupWMClass = "Mullvad VPN";
-      terminal = false;
-    })
-  ];
+  desktopItems = lib.singleton (makeDesktopItem {
+    name = "mullvad-vpn";
+    categories = [ "Network" ];
+    comment = "Mullvad VPN client";
+    desktopName = "Mullvad VPN";
+    exec = "mullvad-vpn";
+    icon = "mullvad-vpn";
+    startupWMClass = "Mullvad VPN";
+    terminal = false;
+  });
 
   passthru.hasMullvadGUI = true;
 
