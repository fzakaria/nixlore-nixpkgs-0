From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mrrescue: inline pname and version
Date: Wed, 01 Oct 2025 18:25:08 +0000
Message-ID: <447801.patch.c1fd305f9354@nixpkgs.nixlore.dev>
In-Reply-To: <447801@nixpkgs.nixlore.dev>
References: <447801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447801/commits/c1fd305f935475e106783f2b05def823257bdf01
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/mr/mrrescue/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index 68669ec75c11..48052f53b47b 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -12,9 +12,6 @@
 }:
 
 let
-  pname = "mrrescue";
-  version = "1.02d-unstable-2018-08-18";
-
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/mrrescue.png";
     sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
@@ -22,7 +19,7 @@ let
 
   desktopItem = makeDesktopItem {
     name = "mrrescue";
-    exec = pname;
+    exec = "mrrescue";
     icon = icon;
     comment = "Arcade-style fire fighting game";
     desktopName = "Mr. Rescue";
@@ -33,7 +30,8 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "${pname}-${version}";
+  pname = "mrrescue";
+  version = "1.02d-unstable-2018-08-18";
 
   src = fetchFromGitHub {
     owner = "SimonLarsen";
@@ -61,11 +59,11 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
-    cp -v mrrescue.love $out/share/games/lovegames/${pname}.love
+    cp -v mrrescue.love $out/share/games/lovegames/mrrescue.love
 
-    makeWrapper ${love}/bin/love $out/bin/${pname} --add-flags $out/share/games/lovegames/${pname}.love
+    makeWrapper ${love}/bin/love $out/bin/mrrescue --add-flags $out/share/games/lovegames/mrrescue.love
 
-    chmod +x $out/bin/${pname}
+    chmod +x $out/bin/mrrescue
     mkdir -p $out/share/applications
     ln -s ${desktopItem}/share/applications/* $out/share/applications/
   '';
