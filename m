From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/52] altair: fix fetchurl attr, hardcode binary/desktop names, fully qualify lib attrs
Date: Sat, 21 Feb 2026 14:28:08 +0000
Message-ID: <492790.patch.1aecdfd45c1d@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/1aecdfd45c1d6377d94c031af49656ff55c54ee1
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `hash` instead of deprecated `sha256`, replace ${pname} with explicit
`altair` in wrapper and .desktop handling, and remove broad `with lib;` in meta.
---
 pkgs/by-name/al/altair/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index e4059055cbeb..e98b119f8fbe 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -22,12 +22,12 @@ appimageTools.wrapType2 {
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    wrapProgram $out/bin/${pname} \
+    wrapProgram $out/bin/altair \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${appimageContents}/altair.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/altair.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=altair'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
 
