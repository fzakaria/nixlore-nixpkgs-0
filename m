From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/93] camunda-modeler: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:33 +0000
Message-ID: <516961.patch.4a32a82a2e87@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/4a32a82a2e87f1aee65fe37bbbe45ab23fad8b0e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/camunda-modeler/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/camunda-modeler/package.nix b/pkgs/by-name/ca/camunda-modeler/package.nix
index e7a3f9c9ab08..bc9f32eb5b53 100644
--- a/pkgs/by-name/ca/camunda-modeler/package.nix
+++ b/pkgs/by-name/ca/camunda-modeler/package.nix
@@ -29,20 +29,20 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/${pname}
-    cp -a {locales,resources} $out/share/${pname}
-    install -Dm644 support/mime-types.xml $out/share/mime/packages/${pname}.xml
+    mkdir -p $out/bin $out/share/camunda-modeler
+    cp -a {locales,resources} $out/share/camunda-modeler
+    install -Dm644 support/mime-types.xml $out/share/mime/packages/camunda-modeler.xml
 
     for SIZE in 16 48 128; do
-      install -D -m0644 support/icon_''${SIZE}.png "$out/share/icons/hicolor/''${SIZE}x''${SIZE}/apps/${pname}.png"
+      install -D -m0644 support/icon_''${SIZE}.png "$out/share/icons/hicolor/''${SIZE}x''${SIZE}/apps/camunda-modeler.png"
     done
 
     runHook postInstall
   '';
 
   postFixup = ''
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
-      --add-flags $out/share/${pname}/resources/app.asar
+    makeWrapper ${electron}/bin/electron $out/bin/camunda-modeler \
+      --add-flags $out/share/camunda-modeler/resources/app.asar
   '';
 
   desktopItems = [
