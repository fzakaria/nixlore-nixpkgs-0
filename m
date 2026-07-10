From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] rPackages.data_table: fix dependencies
Date: Fri, 10 Jul 2026 20:13:01 +0000
Message-ID: <540492.patch.37f87038ce95@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/37f87038ce95c98a60183785c2b4276e5c9d09f3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e44958909424..4561f0be5af3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -651,13 +651,13 @@ let
       pkgs.which
       pkgs.cmake
     ];
-    data_table =
-      with pkgs;
+    data_table = (
+      # added extra parentheses so that `keep-sorted` doesn't get tripped up
       [
-        pkg-config
-        zlib.dev
+        pkgs.pkg-config
       ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
+      ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp
+    );
     datefixR = with pkgs; [
       cargo
       rustc
@@ -1282,6 +1282,7 @@ let
       curl
     ];
     curl = [ pkgs.curl ];
+    data_table = [ pkgs.zlib ];
     deepSNV = with pkgs; [
       xz.dev
       bzip2.dev
