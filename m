From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.opencv: drop opencv override
Date: Tue, 21 Jul 2026 21:05:16 +0000
Message-ID: <544343.patch.beea13732d19@nixpkgs.nixlore.dev>
In-Reply-To: <544343@nixpkgs.nixlore.dev>
References: <544343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544343/commits/beea13732d1986c8c9d346e74ec946b184e9be81
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a7c093f2200c..7c2a6f2a59ea 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1432,6 +1432,7 @@ let
     nloptr = [ pkgs.nlopt ];
     odbc = [ pkgs.unixodbc ];
     oligo = [ pkgs.zlib ];
+    opencv = [ pkgs.opencv ];
     otelsdk = with pkgs; [
       curl
       protobuf
@@ -2545,16 +2546,6 @@ let
       hardeningDisable = [ "format" ];
     });
 
-    opencv =
-      let
-        opencvGtk = pkgs.opencv.override (old: {
-          enableGtk2 = true;
-        });
-      in
-      old.opencv.overrideAttrs (attrs: {
-        buildInputs = attrs.buildInputs ++ [ opencvGtk ];
-      });
-
     openssl = old.openssl.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         PKGCONFIG_CFLAGS = "-I${lib.getDev pkgs.openssl}/include";
