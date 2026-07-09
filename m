From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/42] rPackages.R2SWF: mostly fix dependencies
Date: Thu, 09 Jul 2026 14:50:09 +0000
Message-ID: <540016.patch.c048f1794e92@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/c048f1794e92a8b6edec1afa491ed89956c44912
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 985b9bb2494b..ac791c4cfd94 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -697,11 +697,7 @@ let
       cargo
       rustc
     ];
-    R2SWF = with pkgs; [
-      zlib
-      libpng
-      freetype.dev
-    ];
+    R2SWF = [ pkgs.pkg-config ];
     RAppArmor = [ pkgs.libapparmor ];
     rapportools = [ pkgs.which ];
     rapport = [ pkgs.which ];
@@ -1168,7 +1164,11 @@ let
       zstd.dev
     ];
     RCurl = [ pkgs.curl.dev ];
-    R2SWF = [ pkgs.pkg-config ];
+    R2SWF = with pkgs; [
+      zlib
+      libpng
+      freetype
+    ];
     rDEA = [ pkgs.glpk ];
     rgl = with pkgs; [
       libGLU
