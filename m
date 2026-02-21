From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daggerfall-unity: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:50:14 +0000
Message-ID: <492734.patch.4b200d161dc9@nixpkgs.nixlore.dev>
In-Reply-To: <492734@nixpkgs.nixlore.dev>
References: <492734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492734/commits/4b200d161dc9ad934915fae076398b7ea67d1dbe
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daggerfall-unity/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 565f9c9b3703..637c37756931 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -72,10 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir --parents "$out/bin" "$out/share/doc" "$out/share/pixmaps/"
+    mkdir --parents "$out/bin" "$out/share/doc" "$out/share/icons/hicolor/128x128/apps/"
     cp --recursive * "$out"
-    ln --symbolic "../${finalAttrs.meta.mainProgram}" "$out/bin/"
-    ln --symbolic ../../DaggerfallUnity_Data/Resources/UnityPlayer.png "$out/share/pixmaps/"
+    ln --symbolic "$out/${finalAttrs.meta.mainProgram}" "$out/bin/"
+    ln --symbolic $out/DaggerfallUnity_Data/Resources/UnityPlayer.png $out/share/icons/hicolor/128x128/apps/daggerfall-unity.png
 
     ${lib.strings.concatMapStringsSep "\n" (file: ''
       cp "${file}" "$out/share/doc/${file.name}"
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
       name = "daggerfall-unity";
       desktopName = "Daggerfall Unity";
       comment = finalAttrs.meta.description;
-      icon = "UnityPlayer";
+      icon = "daggerfall-unity";
       exec = finalAttrs.meta.mainProgram;
       categories = [ "Game" ];
     })
