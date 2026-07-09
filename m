From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/42] rPackages.RProtoBuf: fix dependencies
Date: Thu, 09 Jul 2026 14:49:43 +0000
Message-ID: <540016.patch.e3f123bcad2f@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/e3f123bcad2f99ba48579a9cd272c380d6b8bf52
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 91f81bba1a20..33ab929b7b79 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -813,10 +813,7 @@ let
     rpanel = [ pkgs.tclPackages.bwidget ];
     Rpoppler = [ pkgs.poppler ];
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
-    RProtoBuf = with pkgs; [
-      protobuf
-      abseil-cpp.dev
-    ];
+    RProtoBuf = [ pkgs.pkg-config ];
     rsamplr = with pkgs; [
       cargo
       rustc
@@ -1207,7 +1204,10 @@ let
       libpng.dev
     ];
     RGtk2 = [ pkgs.pkg-config ];
-    RProtoBuf = [ pkgs.pkg-config ];
+    RProtoBuf = with pkgs; [
+      protobuf
+      abseil-cpp
+    ];
     Rpoppler = [ pkgs.pkg-config ];
     RPostgres = with pkgs; [ libpq ];
     XML = [ pkgs.pkg-config ];
