From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/42] rPackages.systemfonts: fix dependencies
Date: Thu, 09 Jul 2026 14:49:47 +0000
Message-ID: <540016.patch.ef75a9bb468e@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/ef75a9bb468e0ebe690b95ebf7cbcfd52669b43b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ccc610ba7297..2990190131fc 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -955,10 +955,7 @@ let
       libpng
       freetype.dev
     ];
-    systemfonts = with pkgs; [
-      fontconfig.dev
-      freetype.dev
-    ];
+    systemfonts = [ pkgs.pkg-config ];
     rlas = [ pkgs.pkg-config ];
     TAQMNGR = [ pkgs.zlib.dev ];
     TDA = [ pkgs.gmp ];
@@ -1316,7 +1313,10 @@ let
     stringi = [ pkgs.pkg-config ];
     SynExtend = [ pkgs.zlib.dev ];
     sysfonts = [ pkgs.pkg-config ];
-    systemfonts = [ pkgs.pkg-config ];
+    systemfonts = with pkgs; [
+      fontconfig
+      freetype
+    ];
     tesseract = with pkgs; [
       tesseract
       leptonica
