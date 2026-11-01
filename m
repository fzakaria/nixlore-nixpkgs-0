From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode-desktop: remove unnecessary quotes
Date: Sun, 01 Nov 2026 09:50:00 +0000
Message-ID: <581680.patch.0a1e2f54275d@nixpkgs.nixlore.dev>
In-Reply-To: <581680@nixpkgs.nixlore.dev>
References: <581680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581680/commits/0a1e2f54275dc912ced4766c81e4302ae1320f51
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 1322ec17676c..944e9d20a604 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -124,7 +124,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     bun run build
 
     # Package with electron-builder (unpacked directory mode)
-    cp -r "${electron.dist}" $HOME/.electron-dist
+    cp -r ${electron.dist} "$HOME/.electron-dist"
     chmod -R u+w $HOME/.electron-dist
 
     npx electron-builder --dir \
@@ -158,8 +158,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ''
       (lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
         mkdir -p $out/Applications $out/bin
-        mv packages/desktop/dist/mac-*/OpenCode.app "$out/Applications/OpenCode.app"
-        makeWrapper "$out/Applications/OpenCode.app/Contents/MacOS/OpenCode" $out/bin/opencode-desktop
+        mv packages/desktop/dist/mac-*/OpenCode.app $out/Applications/OpenCode.app
+        makeWrapper $out/Applications/OpenCode.app/Contents/MacOS/OpenCode $out/bin/opencode-desktop
       '')
       (lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
         mkdir -p $out/opt/opencode-desktop
@@ -195,7 +195,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ${lib.getExe rcodesign} sign "$out/Applications/OpenCode.app"
+    ${lib.getExe rcodesign} sign $out/Applications/OpenCode.app
   '';
 
   meta = {
