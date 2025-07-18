From: "Richard J. Acton" <richardjacton@richardjacton.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ia-writer-duospace: unstable-2023-06-16 -> 0-unstable-2023-06-16
Date: Fri, 18 Jul 2025 08:07:38 +0000
Message-ID: <426314.patch.71bd988c58fd@nixpkgs.nixlore.dev>
In-Reply-To: <426314@nixpkgs.nixlore.dev>
References: <426314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426314/commits/71bd988c58fd965105e8edd8002c666fd4368fea
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/ia-writer-quattro/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ia/ia-writer-quattro/package.nix b/pkgs/by-name/ia/ia-writer-quattro/package.nix
index ba6a1dbc68b2..e6db291cf232 100644
--- a/pkgs/by-name/ia/ia-writer-quattro/package.nix
+++ b/pkgs/by-name/ia/ia-writer-quattro/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ia-writer-quattro";
-  version = "unstable-2023-06-16";
+  version = "0-unstable-2023-06-16";
 
   src = fetchFromGitHub {
     owner = "iaolo";
@@ -20,17 +20,16 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
 
     mkdir -p $out/share/fonts/truetype
-    cp -R $src/iA\ Writer\ Quattro/Static/*.ttf $out/share/fonts/truetype
-    cp -R $src/iA\ Writer\ Quattro/Variable/*.ttf $out/share/fonts/truetype
+    cp iA\ Writer\ Quattro/Variable/*.ttf $out/share/fonts/truetype
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "iA Writer Quattro Typeface";
     homepage = "https://github.com/iaolo/iA-Fonts";
-    license = licenses.ofl;
-    platforms = platforms.all;
-    maintainers = [ maintainers.x0ba ];
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.x0ba ];
   };
 }
