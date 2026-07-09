From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/42] rPackages.XML: fix dependencies
Date: Thu, 09 Jul 2026 14:49:45 +0000
Message-ID: <540016.patch.0bfbc9b9082b@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/0bfbc9b9082b351ff9d21d6dfa4bae91b9dcc237
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1d8c815c62b1..a31919164c6e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -991,10 +991,8 @@ let
     ];
     xml2 = [ pkgs.libxml2.dev ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
     XML = with pkgs; [
-      libtool
-      libxml2.dev
-      xmlsec
-      libxslt
+      pkg-config
+      libxml2 # for xml2-config
     ];
     affyPLM = [ pkgs.zlib.dev ];
     BitSeq = [ pkgs.zlib.dev ];
@@ -1210,7 +1208,12 @@ let
     ];
     Rpoppler = [ pkgs.poppler ];
     RPostgres = with pkgs; [ libpq ];
-    XML = [ pkgs.pkg-config ];
+    XML = with pkgs; [
+      libtool
+      libxml2
+      xmlsec
+      libxslt
+    ];
     apsimx = [ pkgs.which ];
     cairoDevice = [ pkgs.pkg-config ];
     CBN2Path = [ pkgs.gsl ];
