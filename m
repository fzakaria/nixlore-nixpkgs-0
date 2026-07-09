From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] rPackages.sysfonts: fix dependencies
Date: Thu, 09 Jul 2026 14:49:48 +0000
Message-ID: <540016.patch.e8eb3820ed81@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/e8eb3820ed8108ea5d8f2b76c9b6c8b744ad095f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2990190131fc..7ccf41d5c574 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -950,11 +950,7 @@ let
     parseLatex = [ pkgs.icu.dev ];
     survSNP = [ pkgs.gsl ];
     svglite = [ pkgs.libpng.dev ];
-    sysfonts = with pkgs; [
-      zlib
-      libpng
-      freetype.dev
-    ];
+    sysfonts = [ pkgs.pkg-config ];
     systemfonts = [ pkgs.pkg-config ];
     rlas = [ pkgs.pkg-config ];
     TAQMNGR = [ pkgs.zlib.dev ];
@@ -1312,7 +1308,11 @@ let
     spate = [ pkgs.pkg-config ];
     stringi = [ pkgs.pkg-config ];
     SynExtend = [ pkgs.zlib.dev ];
-    sysfonts = [ pkgs.pkg-config ];
+    sysfonts = with pkgs; [
+      zlib
+      libpng
+      freetype
+    ];
     systemfonts = with pkgs; [
       fontconfig
       freetype
