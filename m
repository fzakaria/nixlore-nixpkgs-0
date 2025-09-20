From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_top: 4.1.1 -> 4.1.3
Date: Sat, 20 Sep 2025 02:27:45 +0000
Message-ID: <444501.patch.fa632cedf431@nixpkgs.nixlore.dev>
In-Reply-To: <444501@nixpkgs.nixlore.dev>
References: <444501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444501/commits/fa632cedf43131d8abe7dc9fb19ae8a469425046
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/pg_top/pg_top/-/blob/main/HISTORY.rst
---
 pkgs/by-name/pg/pg_top/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pg_top/package.nix b/pkgs/by-name/pg/pg_top/package.nix
index 4252a38283d5..f9125c384d70 100644
--- a/pkgs/by-name/pg/pg_top/package.nix
+++ b/pkgs/by-name/pg/pg_top/package.nix
@@ -1,5 +1,6 @@
 {
   cmake,
+  docutils,
   fetchurl,
   lib,
   libbsd,
@@ -10,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pg_top";
-  version = "4.1.1";
+  version = "4.1.3";
 
   src = fetchurl {
     url = "https://pg_top.gitlab.io/source/pg_top-${version}.tar.xz";
-    sha256 = "sha256-85LObBS9aAt7Ck5yiK0g2CAKxiYtnWp5XnTAUB5ui/k=";
+    sha256 = "sha256-4El3GmfP5UDJOsDxyU5z/s3JKw0jlMb8EB/hvtywwVs=";
   };
 
   buildInputs = [
@@ -23,7 +24,10 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    docutils
+  ];
 
   meta = with lib; {
     description = "'top' like tool for PostgreSQL";
