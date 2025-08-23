From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altair: add darwin support
Date: Sat, 23 Aug 2025 10:26:55 +0000
Message-ID: <436155.patch.2381bb7f8b79@nixpkgs.nixlore.dev>
In-Reply-To: <436155@nixpkgs.nixlore.dev>
References: <436155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436155/commits/2381bb7f8b79d4aee61b346dc7a895a4996c1a15
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altair/package.nix | 90 +++++++++++++++++++++++-------
 1 file changed, 69 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index 874d8b8d5b57..684d385690bd 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -1,37 +1,85 @@
 {
   lib,
+  stdenv,
   appimageTools,
   makeWrapper,
   fetchurl,
+  _7zz,
 }:
 
-appimageTools.wrapType2 (finalAttrs: {
+let
   pname = "altair";
   version = "8.5.11";
 
-  src = fetchurl {
-    url = "https://github.com/altair-graphql/altair/releases/download/v${finalAttrs.version}/altair_${finalAttrs.version}_x86_64_linux.AppImage";
-    sha256 = "sha256-WRAlsrDcw/xNwbFvEVvR/ErZa4aynfj8dBRMEVNrI78=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands = ''
-    wrapProgram $out/bin/altair \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    install -m 444 -D ${finalAttrs.contents}/altair.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/altair.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=altair'
-    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
-  '';
-
   meta = {
     description = "Feature-rich GraphQL Client IDE";
     mainProgram = "altair";
     homepage = "https://github.com/altair-graphql/altair";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ evalexpr ];
-    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      evalexpr
+      kashw2
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-})
+
+  linux = appimageTools.wrapType2 (finalAttrs: {
+    inherit pname version;
+
+    src = fetchurl {
+      url = "https://github.com/altair-graphql/altair/releases/download/v${finalAttrs.version}/altair_${finalAttrs.version}_x86_64_linux.AppImage";
+      hash = "sha256-WRAlsrDcw/xNwbFvEVvR/ErZa4aynfj8dBRMEVNrI78=";
+    };
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    extraInstallCommands = ''
+      wrapProgram $out/bin/altair \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+
+      install -m 444 -D ${finalAttrs.contents}/altair.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/altair.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=altair'
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+    '';
+
+    meta = meta // {
+      platforms = [ "x86_64-linux" ];
+    };
+  });
+
+  darwin = stdenv.mkDerivation (finalAttrs: {
+    inherit pname version;
+
+    src = fetchurl {
+      url = "https://github.com/altair-graphql/altair/releases/download/v${finalAttrs.version}/altair_${finalAttrs.version}_arm64_mac.dmg";
+      hash = "sha256-DtOmDKdlkU/QCAcHNx8Ps7Tx4b767r/3yuf9S07cuxI=";
+    };
+
+    nativeBuildInputs = [
+      _7zz
+      makeWrapper
+    ];
+
+    sourceRoot = "Altair GraphQL Client ${finalAttrs.version}-arm64";
+
+    unpackPhase = ''
+      runHook preUnpack
+      7zz x $src -snld -x!*/Applications
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/{Applications,bin}
+      cp -R "Altair GraphQL Client.app" $out/Applications
+      makeWrapper "$out/Applications/Altair GraphQL Client.app/Contents/MacOS/Altair GraphQL Client" $out/bin/altair
+      runHook postInstall
+    '';
+
+    meta = meta // {
+      platforms = [ "aarch64-darwin" ];
+    };
+  });
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
