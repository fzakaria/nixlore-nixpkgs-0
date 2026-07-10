From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] rPackages.{yyjsonr,arcgisplaces}: fix dependencies
Date: Fri, 10 Jul 2026 20:14:01 +0000
Message-ID: <540492.patch.ef6d97c007ca@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/ef6d97c007cae6bb10879eb32b11cd4fb41eb430
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4f33d708e2c0..8e9f27cec0f6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -520,10 +520,9 @@ let
       rustc
     ];
     arcgisplaces = with pkgs; [
-      pkg-config
-      openssl.dev
       cargo
       rustc
+      pkg-config
     ];
     arcgisutils = with pkgs; [
       cargo
@@ -968,7 +967,6 @@ let
       cargo
       rustc
     ];
-    yyjsonr = with pkgs; [ zlib.dev ];
     # keep-sorted end
   };
 
@@ -1213,6 +1211,7 @@ let
     affyPLM = [ pkgs.zlib ];
     affyio = [ pkgs.zlib ];
     apsimx = [ pkgs.which ];
+    arcgisplaces = [ pkgs.openssl ];
     archive = [ pkgs.libarchive ];
     arrangements = with pkgs; [ gmp.dev ];
     asciicast = with pkgs; [
@@ -1633,6 +1632,7 @@ let
         libxml2
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [ xz ];
+    yyjsonr = [ pkgs.zlib ];
     zlib = [ pkgs.zlib.dev ];
     # keep-sorted end
   };
