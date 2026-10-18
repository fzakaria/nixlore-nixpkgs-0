From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saleae-logic-2: add aarch64-darwin support
Date: Sun, 18 Oct 2026 00:20:46 +0000
Message-ID: <575448.patch.98363ff1e498@nixpkgs.nixlore.dev>
In-Reply-To: <575448@nixpkgs.nixlore.dev>
References: <575448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575448/commits/98363ff1e498cb8f7d4502f4898501c5ab5d2859
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saleae-logic-2/package.nix | 156 +++++++++++++--------
 1 file changed, 94 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 6cb27e9292fb..c8bf8e8a0f78 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -1,15 +1,28 @@
 {
   lib,
+  stdenvNoCC,
   fetchurl,
+  fetchzip,
+  makeWrapper,
   makeDesktopItem,
   appimageTools,
 }:
 let
   pname = "saleae-logic-2";
   version = "2.4.44";
-  src = fetchurl {
-    url = "https://downloads2.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
-    hash = "sha256-lJp0al4tRqXwb6I8iziCav481XNAuEjASo1ZfUWdYLU=";
+  meta = {
+    homepage = "https://www.saleae.com/";
+    changelog = "https://ideas.saleae.com/f/changelog/";
+    description = "Software for Saleae logic analyzers";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      j-hui
+      newam
+    ];
   };
   desktopItem = makeDesktopItem {
     name = "saleae-logic-2";
@@ -21,65 +34,84 @@ let
     categories = [ "Development" ];
   };
 in
-appimageTools.wrapType2 {
-  inherit pname version src;
+(
+  if stdenvNoCC.hostPlatform.isDarwin then
+    (stdenvNoCC.mkDerivation {
+      inherit pname version meta;
 
-  extraInstallCommands =
-    let
-      appimageContents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      mkdir -p $out/etc/udev/rules.d
-      cp ${appimageContents}/resources/linux-x64/99-SaleaeLogic.rules $out/etc/udev/rules.d/
-      mkdir $out/share
-      ln -s ${desktopItem}/share/applications $out/share/
-      for size in 16 32 48 64 128 256; do
-        install -Dm644 -t $out/share/icons/hicolor/"$size"x"$size"/apps \
-          ${appimageContents}/usr/share/icons/hicolor/"$size"x"$size"/apps/Logic.png
-      done
-    '';
+      src = fetchzip {
+        url = "https://downloads2.saleae.com/logic2/Logic-${version}-macos-arm64.zip";
+        stripRoot = false;
+        hash = "sha256-xWR+S093DgugamWOvwpE/vkgKrN8/02GKUfHm5qFmO0=";
+      };
 
-  extraPkgs =
-    pkgs: with pkgs; [
-      wget
-      unzip
-      glib
-      libx11
-      libxcb
-      libxcomposite
-      libxcursor
-      libxdamage
-      libxext
-      libxfixes
-      libxi
-      libxrender
-      libxtst
-      nss
-      nspr
-      dbus
-      gdk-pixbuf
-      gtk3
-      pango
-      atk
-      cairo
-      expat
-      libxrandr
-      libxscrnsaver
-      alsa-lib
-      at-spi2-core
-      cups
-      libxcrypt-legacy
-    ];
+      nativeBuildInputs = [ makeWrapper ];
 
-  meta = {
-    homepage = "https://www.saleae.com/";
-    changelog = "https://ideas.saleae.com/f/changelog/";
-    description = "Software for Saleae logic analyzers";
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [
-      j-hui
-      newam
-    ];
-  };
-}
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out/{Applications,bin}
+        cp -r "Saleae Logic.app" $out/Applications/
+
+        makeWrapper $out/Applications/*.app/Contents/MacOS/Logic $out/bin/Logic
+
+        runHook postInstall
+      '';
+    })
+  else
+    (appimageTools.wrapType2 (finalAttrs: {
+      inherit pname version meta;
+
+      src = fetchurl {
+        url = "https://downloads2.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
+        hash = "sha256-lJp0al4tRqXwb6I8iziCav481XNAuEjASo1ZfUWdYLU=";
+      };
+
+      extraInstallCommands =
+        let
+          appimageContents = appimageTools.extract { inherit (finalAttrs) pname version src; };
+        in
+        ''
+          mkdir -p $out/etc/udev/rules.d
+          cp ${appimageContents}/resources/linux-x64/99-SaleaeLogic.rules $out/etc/udev/rules.d/
+          mkdir $out/share
+          ln -s ${desktopItem}/share/applications $out/share/
+          for size in 16 32 48 64 128 256; do
+            install -Dm644 -t $out/share/icons/hicolor/"$size"x"$size"/apps \
+              ${appimageContents}/usr/share/icons/hicolor/"$size"x"$size"/apps/Logic.png
+          done
+        '';
+
+      extraPkgs =
+        pkgs: with pkgs; [
+          wget
+          unzip
+          glib
+          libx11
+          libxcb
+          libxcomposite
+          libxcursor
+          libxdamage
+          libxext
+          libxfixes
+          libxi
+          libxrender
+          libxtst
+          nss
+          nspr
+          dbus
+          gdk-pixbuf
+          gtk3
+          pango
+          atk
+          cairo
+          expat
+          libxrandr
+          libxscrnsaver
+          alsa-lib
+          at-spi2-core
+          cups
+          libxcrypt-legacy
+        ];
+    }))
+)
