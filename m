From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mendeley: simplify AppImage wrapping, remove imagemagick, fix desktop/icon install
Date: Sun, 16 Aug 2026 15:28:15 +0000
Message-ID: <553356.patch.446f93fc5e81@nixpkgs.nixlore.dev>
In-Reply-To: <553356@nixpkgs.nixlore.dev>
References: <553356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553356/commits/446f93fc5e811db6c5e5754b1c2d9ac0f034ade4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch to `wrapType2 (finalAttrs: { ... })` style for cleaner access to
  `finalAttrs.contents` and `finalAttrs.version`.
- Drop `imagemagick` dependency by installing the bundled 512×512 icon directly.
- Remove manual renaming of the AppImage binary; rely on wrapType2’s default
  `mendeley` executable.
- Install the upstream `.desktop` file from extracted contents and patch Exec to
  point to the wrapped binary.
- Update `mainProgram` to `mendeley`.
- Add strictDeps and structuredAttrs
---
 pkgs/applications/office/mendeley/default.nix | 31 +++++++------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
index eb08cecb39fb..2c3326af8a21 100644
--- a/pkgs/applications/office/mendeley/default.nix
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -2,35 +2,27 @@
   lib,
   fetchurl,
   appimageTools,
-  imagemagick,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "mendeley";
   version = "2.145.0";
 
-  executableName = "${pname}-reference-manager";
-
   src = fetchurl {
-    url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${version}-x86_64.AppImage";
+    url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
     hash = "sha256-yuoNGAV6JuPfm5GagzD4R2ojBRpKo9aZ8K92jC63MQE=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   extraInstallCommands = ''
-    mv $out/bin/$pname $out/bin/${executableName}
-    install -m 444 -D ${appimageContents}/${executableName}.desktop $out/share/applications/${executableName}.desktop
-    ${imagemagick}/bin/convert ${appimageContents}/${executableName}.png -resize 512x512 ${pname}_512.png
-    install -m 444 -D ${pname}_512.png $out/share/icons/hicolor/512x512/apps/${executableName}.png
+    install -m 444 -D ${finalAttrs.contents}/mendeley-reference-manager.desktop $out/share/applications/mendeley-reference-manager.desktop
 
-    substituteInPlace $out/share/applications/${executableName}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${executableName}'
+    install -m 444 -D ${finalAttrs.contents}/mendeley-reference-manager.png $out/share/icons/hicolor/512x512/apps/mendeley-reference-manager.png
+
+    substituteInPlace $out/share/applications/mendeley-reference-manager.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=mendeley'
   '';
 
   meta = {
@@ -40,7 +32,6 @@ appimageTools.wrapType2 {
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = [ ];
-    mainProgram = "mendeley-reference-manager";
+    mainProgram = "mendeley";
   };
-
-}
+})
