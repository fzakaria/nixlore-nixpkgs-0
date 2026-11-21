From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] es-de: switch to finalAttrs.contents
Date: Sat, 21 Nov 2026 14:49:41 +0000
Message-ID: <591350.patch.6bac3b10bc15@nixpkgs.nixlore.dev>
In-Reply-To: <591350@nixpkgs.nixlore.dev>
References: <591350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591350/commits/6bac3b10bc15f189b78ac747ef17c7bd02c34d51
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/es-de/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/es/es-de/package.nix b/pkgs/by-name/es/es-de/package.nix
index 9b00a31024ef..05b62b010eef 100644
--- a/pkgs/by-name/es/es-de/package.nix
+++ b/pkgs/by-name/es/es-de/package.nix
@@ -13,16 +13,10 @@ appimageTools.wrapType2 (finalAttrs: {
     hash = "sha256-q8KZmhI4X4V3W9P5hvqJHHa2nfN5H3wS5MeDzzw2MPU=";
   };
 
-  extraInstallCommands =
-    let
-      appimageContents = appimageTools.extract {
-        inherit (finalAttrs) pname version src;
-      };
-    in
-    ''
-      install -Dm 444 ${appimageContents}/org.es_de.frontend.desktop -t $out/share/applications
-      cp -r ${appimageContents}/usr/share/icons $out/share
-    '';
+  extraInstallCommands = ''
+    install -Dm 444 ${finalAttrs.contents}/org.es_de.frontend.desktop -t $out/share/applications
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
+  '';
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
