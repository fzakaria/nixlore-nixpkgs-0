From: "mochie~!" <187453775+mochienya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godsvg: 1.0-alpha14 -> 1.0-alpha15
Date: Sat, 09 May 2026 23:18:35 +0000
Message-ID: <518523.patch.0485c167e750@nixpkgs.nixlore.dev>
In-Reply-To: <518523@nixpkgs.nixlore.dev>
References: <518523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518523/commits/0485c167e750c323de274d298f28049d87009b63
X-GitHub-Login: mochienya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godsvg/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
index 5065e77b2684..13affaf2ac5a 100644
--- a/pkgs/by-name/go/godsvg/package.nix
+++ b/pkgs/by-name/go/godsvg/package.nix
@@ -5,16 +5,17 @@
   lib,
   fetchFromGitHub,
   nix-update-script,
+  enableWayland ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "godsvg";
-  version = "1.0-alpha14";
+  version = "1.0-alpha15";
   src = fetchFromGitHub {
     owner = "MewPurPur";
     repo = "GodSVG";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bo45Zu13RRPxf5tZhCxAulTe61o9kwqX1nEFJDaeBng=";
+    hash = "sha256-vEwkpYMIqiqCFVNE7UzEts/lSS9zR+AgvvSr+vj0Aas=";
   };
 
   nativeBuildInputs = [
@@ -53,11 +54,15 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${godot_4_6}/bin/godot4 $out/bin/godsvg \
     --add-flag "--main-pack" \
-    --add-flag "$out/share/godsvg/godsvg.pck"
+    --add-flag "$out/share/godsvg/godsvg.pck" \
+    ${lib.optionalString enableWayland ''
+      --add-flag "--display-driver" \
+      --add-flag wayland
+    ''}
 
     install -Dm444 ./assets/logos/icon.svg $out/share/icons/hicolor/scalable/apps/godsvg.svg
     install -Dm444 ./assets/logos/icon.png $out/share/icons/hicolor/256x256/apps/godsvg.png
-    install -Dm444 ./assets/GodSVG.desktop $out/share/applications/GodSVG.desktop
+    install -Dm444 ./no_export/distribution/com.godsvg.GodSVG.desktop $out/share/applications/GodSVG.desktop
 
     runHook postInstall
   '';
