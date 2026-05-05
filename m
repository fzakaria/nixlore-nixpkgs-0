From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/93] bloomrpc: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:19 +0000
Message-ID: <516961.patch.019afeed1516@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/019afeed15168a486041e82d52b7eff6c7db0543
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloomrpc/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bl/bloomrpc/package.nix b/pkgs/by-name/bl/bloomrpc/package.nix
index 40b35cd31902..0b5e5b9e5350 100644
--- a/pkgs/by-name/bl/bloomrpc/package.nix
+++ b/pkgs/by-name/bl/bloomrpc/package.nix
@@ -9,8 +9,8 @@ let
   version = "1.5.3";
 
   src = fetchurl {
-    url = "https://github.com/uw-labs/${pname}/releases/download/${version}/BloomRPC-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
+    url = "https://github.com/uw-labs/bloomrpc/releases/download/${version}/BloomRPC-${version}.AppImage";
+    name = "bloomrpc-${version}.AppImage";
     hash = "sha512-PebdYDpcplPN5y3mRu1mG6CXenYfYvBXNLgIGEr7ZgKnR5pIaOfJNORSNYSdagdGDb/B1sxuKfX4+4f2cqgb6Q==";
   };
 
@@ -26,11 +26,11 @@ appimageTools.wrapType2 {
   '';
 
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png \
-      $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${appimageContents}/bloomrpc.desktop $out/share/applications/bloomrpc.desktop
+    install -m 444 -D ${appimageContents}/bloomrpc.png \
+      $out/share/icons/hicolor/512x512/apps/bloomrpc.png
+    substituteInPlace $out/share/applications/bloomrpc.desktop \
+      --replace 'Exec=AppRun' 'Exec=bloomrpc'
   '';
 
   meta = {
