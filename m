From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] rPackages.httpuv: use system libuv
Date: Wed, 12 Aug 2026 22:46:13 +0000
Message-ID: <552051.patch.9e4efccb2bae@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/9e4efccb2bae33e00c7b82ea744b62368cb6e61e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 92262c74d37f..1f531991951e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -717,6 +717,7 @@ let
       pkgs.which
       pkgs.cmake
     ];
+    httpuv = [ pkgs.pkg-config ];
     hypergeo2 = [ pkgs.pkg-config ];
     iBMQ = [ pkgs.gsl ]; # for gsl-config
     image_textlinedetector = [ pkgs.pkg-config ];
@@ -1374,7 +1375,10 @@ let
     hadron = [ pkgs.gsl ];
     haven = [ pkgs.zlib ];
     hipread = [ pkgs.zlib ];
-    httpuv = [ pkgs.zlib ];
+    httpuv = with pkgs; [
+      libuv
+      zlib
+    ];
     hypergeo2 = with pkgs; [
       gmp
       mpfr
