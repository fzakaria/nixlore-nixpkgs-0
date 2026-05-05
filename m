From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/93] clickup: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:50 +0000
Message-ID: <516961.patch.ff8916baec8a@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/ff8916baec8af4e7c3b3fa85b6f1526d795eb110
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index 6f77e0149a61..8c3bde6d89f9 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -38,9 +38,9 @@ stdenvNoCC.mkDerivation {
     mkdir -p $out/
     cp -r bin $out/bin
 
-    mkdir -p $out/share/${pname}
-    cp -r ${appimageContents}/locales $out/share/${pname}
-    cp -r ${appimageContents}/resources $out/share/${pname}
+    mkdir -p $out/share/clickup
+    cp -r ${appimageContents}/locales $out/share/clickup
+    cp -r ${appimageContents}/resources $out/share/clickup
     cp -r --no-preserve=mode ${appimageContents}/usr/share/icons $out/share/
     find $out/share/icons -name desktop.png -execdir mv {} clickup.png \;
 
@@ -50,7 +50,7 @@ stdenvNoCC.mkDerivation {
       --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=clickup' \
       --replace-fail 'Icon=desktop' 'Icon=clickup'
 
-    wrapProgram $out/bin/${pname} \
+    wrapProgram $out/bin/clickup \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer}} --no-update"
 
     runHook postInstall
