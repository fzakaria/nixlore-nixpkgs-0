From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wootility: use finalAttrs
Date: Wed, 18 Nov 2026 21:41:54 +0000
Message-ID: <590089.patch.504f55dea154@nixpkgs.nixlore.dev>
In-Reply-To: <590089@nixpkgs.nixlore.dev>
References: <590089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590089/commits/504f55dea154a0a9b5e41825ed5a1bafcac8f608
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wootility/package.nix | 30 ++++++++++-----------------
 1 file changed, 11 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 5a25cf0d9445..8d33c44bf3e0 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -5,35 +5,27 @@
   makeWrapper,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "wootility";
   version = "5.4.2";
   src = fetchurl {
-    url = "https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/Wootility-${version}.AppImage";
+    url = "https://wootility-updates.ams3.cdn.digitaloceanspaces.com/wootility-linux/Wootility-${finalAttrs.version}.AppImage";
     hash = "sha512-3n73cnXW81w+7ta6+nnPymEriU9CpfKwX8DFNuxuNMMEBCyL6YgpQmxa0qKY6hr9WiiHQyuqvrSe+bXURwv31w==";
   };
-in
-
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   passthru.updateScript = ./update.sh;
 
   nativeBuildInputs = [ makeWrapper ];
 
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      wrapProgram $out/bin/wootility \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+  extraInstallCommands = ''
+    wrapProgram $out/bin/wootility \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-      install -Dm444 ${contents}/wootility.desktop -t $out/share/applications
-      install -Dm444 ${contents}/wootility.png -t $out/share/icons
-      substituteInPlace $out/share/applications/wootility.desktop \
-        --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=wootility'
-    '';
+    install -Dm444 ${finalAttrs.contents}/wootility.desktop -t $out/share/applications
+    install -Dm444 ${finalAttrs.contents}/wootility.png -t $out/share/icons
+    substituteInPlace $out/share/applications/wootility.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox' 'Exec=wootility'
+  '';
 
   profile = ''
     export LC_ALL=C.UTF-8
@@ -56,4 +48,4 @@ appimageTools.wrapType2 {
     ];
     mainProgram = "wootility";
   };
-}
+})
