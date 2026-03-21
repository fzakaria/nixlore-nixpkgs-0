From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] sienna: support darwin
Date: Sat, 21 Mar 2026 07:44:52 +0000
Message-ID: <501873.patch.69b32c81261b@nixpkgs.nixlore.dev>
In-Reply-To: <501873@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873/commits/69b32c81261b5a472c2c4fd562328e9368fd1a89
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sienna/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/si/sienna/package.nix b/pkgs/by-name/si/sienna/package.nix
index 00e2c2647ab4..ed712585529e 100644
--- a/pkgs/by-name/si/sienna/package.nix
+++ b/pkgs/by-name/si/sienna/package.nix
@@ -13,19 +13,19 @@ stdenv.mkDerivation rec {
   version = "1.0d";
 
   src = fetchurl {
-    url = "https://github.com/SimonLarsen/${pname}/releases/download/v${version}/${pname}-${version}.love";
-    sha256 = "sha256-1bFjhN7jL/PMYMJH1ete6uyHTYsTGgoP60sf/sJTLlU=";
+    url = "https://github.com/SimonLarsen/sienna/releases/download/v${version}/sienna-${version}.love";
+    hash = "sha256-1bFjhN7jL/PMYMJH1ete6uyHTYsTGgoP60sf/sJTLlU=";
   };
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/sienna.png";
-    sha256 = "12q2rhk39dmb6ir50zafn8dylaad5gns8z3y21mfjabc5l5g02nn";
+    hash = "sha256-1grwCi1sKelqEH58pO0rTSnqG7JOfVByNKu2NCbMAos=";
   };
 
   desktopItems = [
     (makeDesktopItem {
       name = "sienna";
-      exec = pname;
+      exec = "sienna";
       icon = icon;
       comment = "Fast-paced one button platformer";
       desktopName = "Sienna";
@@ -46,9 +46,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
-    cp -v $src $out/share/games/lovegames/${pname}.love
+    cp -v $src $out/share/games/lovegames/sienna.love
 
-    makeWrapper ${love}/bin/love $out/bin/${pname} --add-flags $out/share/games/lovegames/${pname}.love
+    makeWrapper ${lib.getExe love} $out/bin/sienna --add-flags $out/share/games/lovegames/sienna.love
     runHook postInstall
   '';
 
@@ -56,8 +56,9 @@ stdenv.mkDerivation rec {
     description = "Fast-paced one button platformer";
     mainProgram = "sienna";
     homepage = "https://tangramgames.dk/games/sienna";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.free;
+    platforms = love.meta.platforms;
+    license = lib.licenses.zlib;
+    maintainers = [ ];
   };
 
 }
