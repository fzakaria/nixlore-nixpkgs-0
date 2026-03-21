From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] mrrescue: support darwin
Date: Sat, 21 Mar 2026 07:44:50 +0000
Message-ID: <501873.patch.e30363925508@nixpkgs.nixlore.dev>
In-Reply-To: <501873@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873/commits/e30363925508cc6fdeacd2a31e8e348e643d9e67
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrrescue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index d0ad259680d4..370a2c7eed04 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
 
     cp -v mrrescue.love $out/share/games/lovegames/mrrescue.love
 
-    makeWrapper ${love}/bin/love $out/bin/mrrescue --add-flags $out/share/games/lovegames/mrrescue.love
+    makeWrapper ${lib.getExe love} $out/bin/mrrescue --add-flags $out/share/games/lovegames/mrrescue.love
 
     chmod +x $out/bin/mrrescue
     mkdir -p $out/share/applications
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     description = "Arcade-style fire fighting game";
     mainProgram = "mrrescue";
     maintainers = [ ];
-    platforms = lib.platforms.linux;
+    platforms = love.meta.platforms;
     license = lib.licenses.zlib;
     downloadPage = "http://tangramgames.dk/games/mrrescue";
   };
