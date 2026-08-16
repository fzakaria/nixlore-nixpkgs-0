From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] artisan: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:13 +0000
Message-ID: <553377.patch.52d588fd2466@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/52d588fd2466c3a931dcaf95615026971da0c9b3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artisan/package.nix | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index ac579b8dec1f..aab122f908d2 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -4,25 +4,19 @@
   fetchurl,
   nix-update-script,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
   pname = "artisan";
   version = "4.0.2";
 
   src = fetchurl {
-    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${version}/${pname}-linux-${version}.AppImage";
+    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${finalAttrs.version}/artisan-linux-${finalAttrs.version}.AppImage";
     hash = "sha256-KmjqM3gYpxxjEBaXjF5zvL8bgfgD8IKvAX0xYf29J48=";
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
-    install -m 444 -D ${appimageContents}/artisan.png $out/share/applications/artisan.png
+    install -m 444 -D ${finalAttrs.contents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
+    install -m 444 -D ${finalAttrs.contents}/artisan.png $out/share/applications/artisan.png
   '';
 
   passthru.updateScript = nix-update-script {
@@ -32,7 +26,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "Visual scope for coffee roasters";
     homepage = "https://artisan-scope.org/";
-    changelog = "https://github.com/artisan-roaster-scope/artisan/releases/tag/v${version}";
+    changelog = "https://github.com/artisan-roaster-scope/artisan/releases/tag/v${finalAttrs.version}";
     downloadPage = "https://github.com/artisan-roaster-scope/artisan/releases";
     license = lib.licenses.gpl3Only;
     mainProgram = "artisan";
@@ -40,4 +34,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ bohreromir ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
