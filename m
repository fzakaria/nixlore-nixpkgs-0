From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] rPackages.data_table: fix missing openmp dependency
Date: Wed, 12 Aug 2026 22:46:20 +0000
Message-ID: <552051.patch.c4f343e0916f@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/c4f343e0916f65b5f43f4732436473249fad5dc9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d37e9dfeab0c..c27597586c02 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -612,13 +612,7 @@ let
       pkgs.which
       pkgs.cmake
     ];
-    data_table = (
-      # added extra parentheses so that `keep-sorted` doesn't get tripped up
-      [
-        pkgs.pkg-config
-      ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp
-    );
+    data_table = [ pkgs.pkg-config ];
     datefixR = with pkgs; [
       cargo
       rustc
@@ -1297,7 +1291,13 @@ let
       curl
     ];
     curl = [ pkgs.curl ];
-    data_table = [ pkgs.zlib ];
+    data_table = (
+      # added extra parentheses so that `keep-sorted` doesn't get tripped up
+      [
+        pkgs.zlib
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp
+    );
     deepSNV = with pkgs; [
       xz
       bzip2
