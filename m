From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zettlr: use finalAttrs
Date: Fri, 20 Nov 2026 20:53:18 +0000
Message-ID: <590992.patch.7419ca24a263@nixpkgs.nixlore.dev>
In-Reply-To: <590992@nixpkgs.nixlore.dev>
References: <590992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590992/commits/7419ca24a263a2a0f8911832dd45c498e2d73307
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zettlr/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index a3eb286781e8..f54a3d27718f 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -7,20 +7,15 @@
 }:
 
 # Based on https://gist.github.com/msteen/96cb7df66a359b827497c5269ccbbf94 and joplin-desktop nixpkgs.
-let
+appimageTools.wrapType2 (finalAttrs: {
+
   pname = "zettlr";
   version = "4.10.0";
 
   src = fetchurl {
-    url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
+    url = "https://github.com/Zettlr/Zettlr/releases/download/v${finalAttrs.version}/Zettlr-${finalAttrs.version}-x86_64.appimage";
     hash = "sha256-v290WMI3eBjV1O0AinIcKVvsLCXVcM+PVNBT+IGVCPw=";
   };
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
 
   extraPkgs = pkgs: [
     pkgs.texliveMedium
@@ -32,10 +27,10 @@ appimageTools.wrapType2 rec {
   extraInstallCommands = ''
     wrapProgram $out/bin/zettlr \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    install -m 444 -D ${appimageContents}/Zettlr.desktop $out/share/applications/Zettlr.desktop
-    install -m 444 -D ${appimageContents}/Zettlr.png $out/share/icons/hicolor/512x512/apps/Zettlr.png
+    install -m 444 -D ${finalAttrs.contents}/Zettlr.desktop $out/share/applications/Zettlr.desktop
+    install -m 444 -D ${finalAttrs.contents}/Zettlr.png $out/share/icons/hicolor/512x512/apps/Zettlr.png
     substituteInPlace $out/share/applications/Zettlr.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+      --replace-fail 'Exec=AppRun' 'Exec=zettlr'
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -48,4 +43,4 @@ appimageTools.wrapType2 rec {
     license = lib.licenses.gpl3;
     mainProgram = "zettlr";
   };
-}
+})
