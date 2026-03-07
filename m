From: "ximimoments" <valentinomartinezferreira456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] katifetch: init at 13.1
Date: Sat, 07 Mar 2026 23:57:16 +0000
Message-ID: <497735.patch.68c2b3b283e2@nixpkgs.nixlore.dev>
In-Reply-To: <497735@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735/commits/68c2b3b283e27c1c4afbde4e1b47ee33364dd1c5
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
index ef82c10284af..1a7a74fce175 100644
--- a/pkgs/by-name/ka/katifetch/package.nix
+++ b/pkgs/by-name/ka/katifetch/package.nix
@@ -1,11 +1,13 @@
-{ stdenv, fetchzip }:
+{ stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation {
   pname = "katifetch";
   version = "13.1";
 
-  src = fetchzip {
-    url = "https://github.com/ximimoments/katifetch/archive/refs/tags/13.1.zip";
+  src = fetchFromGitHub {
+    owner = "ximimoments";
+    repo = "katifetch";
+    rev = "13.1";
     sha256 = "1y4arp28807z28k9p69qsm0afn71cbwrpx2s3a9g7bxcpqbrnkzy";
   };
 
@@ -18,5 +20,8 @@ stdenv.mkDerivation {
   meta = {
     description = "Fast and customizable Neofetch alternative written in Bash";
     homepage = "https://github.com/ximimoments/katifetch";
+    license = stdenv.lib.licenses.mit;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+    maintainers = with stdenv.lib.maintainers; [ ximimoments ];
   };
 }
