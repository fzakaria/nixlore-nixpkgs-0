From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.V8: fix build by pinning nodejs to nodejs_22
Date: Sat, 17 Jan 2026 03:06:47 +0000
Message-ID: <480896.patch.7a5f8418dee3@nixpkgs.nixlore.dev>
In-Reply-To: <480896@nixpkgs.nixlore.dev>
References: <480896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480896/commits/7a5f8418dee306e83e817eb2f968b399f6311a78
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index df78ab1250b1..5e54e69137c8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -958,7 +958,7 @@ let
       rustc
     ];
     vdiffr = [ pkgs.libpng.dev ];
-    V8 = [ pkgs.nodejs.libv8 ];
+    V8 = [ pkgs.nodejs_22.libv8 ]; # when unpinning the version, don't forget about the other usages later
     xactonomial = with pkgs; [
       cargo
       rustc
@@ -2514,8 +2514,9 @@ let
       '';
 
       preConfigure = ''
-        export INCLUDE_DIR=${pkgs.nodejs.libv8}/include
-        export LIB_DIR=${pkgs.nodejs.libv8}/lib
+        # when unpinning the version, don't forget about the other usage earlier
+        export INCLUDE_DIR=${pkgs.nodejs_22.libv8}/include
+        export LIB_DIR=${pkgs.nodejs_22.libv8}/lib
         patchShebangs configure
       '';
 
