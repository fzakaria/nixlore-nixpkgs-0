From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubelify: use finalAttrs
Date: Sat, 21 Nov 2026 14:15:23 +0000
Message-ID: <591337.patch.a4b61f8bf890@nixpkgs.nixlore.dev>
In-Reply-To: <591337@nixpkgs.nixlore.dev>
References: <591337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591337/commits/a4b61f8bf89046e9a85ef2c03a44fb5a535cc7a1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubelify/package.nix | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cu/cubelify/package.nix b/pkgs/by-name/cu/cubelify/package.nix
index f831ee00ebdf..73a472c62f9c 100644
--- a/pkgs/by-name/cu/cubelify/package.nix
+++ b/pkgs/by-name/cu/cubelify/package.nix
@@ -4,29 +4,25 @@
   lib,
   makeWrapper,
 }:
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 (finalAttrs: {
   pname = "cubelify";
   version = "1.25.14";
 
   src = fetchurl {
-    url = "https://storage.cubelify.com/overlay/v1/Cubelify%20Overlay-${version}.AppImage";
+    url = "https://storage.cubelify.com/overlay/v1/Cubelify%20Overlay-${finalAttrs.version}.AppImage";
     hash = "sha512-R2J1u+XAeOwNe6lzsntXzIU0wk7UEXa4QBncpMnc3qgp/uYzaV+rBbk5+NyL+GBjLEVPkUDoMjoL2K2iCZpdYw==";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      wrapProgram $out/bin/cubelify \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-      install -Dm444 ${contents}/cubelify-overlay.desktop -t $out/share/applications/
-      install -Dm444 ${contents}/cubelify-overlay.png -t $out/share/icons
-      substituteInPlace $out/share/applications/cubelify-overlay.desktop \
-        --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=cubelify'
-    '';
+  extraInstallCommands = ''
+    wrapProgram $out/bin/cubelify \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+    install -Dm444 ${finalAttrs.contents}/cubelify-overlay.desktop -t $out/share/applications/
+    install -Dm444 ${finalAttrs.contents}/cubelify-overlay.png -t $out/share/icons
+    substituteInPlace $out/share/applications/cubelify-overlay.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=cubelify'
+  '';
 
   passthru.updateScript = ./update.sh;
 
@@ -38,4 +34,4 @@ appimageTools.wrapType2 rec {
     maintainers = with lib.maintainers; [ yunfachi ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
