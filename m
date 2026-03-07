From: "ximimoments" <valentinomartinezferreira456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] init Katifetch 13.1
Date: Sat, 07 Mar 2026 23:57:18 +0000
Message-ID: <497735.patch.5b5e284d7d55@nixpkgs.nixlore.dev>
In-Reply-To: <497735@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735/commits/5b5e284d7d55826ecd53b590449fe7dbbee12d62
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ka/katifetch/package.nix b/pkgs/by-name/ka/katifetch/package.nix
index 3b33b7cc54ea..6650b4dd0863 100644
--- a/pkgs/by-name/ka/katifetch/package.nix
+++ b/pkgs/by-name/ka/katifetch/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, pciutils, coreutils }:
+{ stdenv, fetchFromGitHub, bash, pciutils, coreutils, lib }:
 
 stdenv.mkDerivation {
   pname = "katifetch";
@@ -11,7 +11,8 @@ stdenv.mkDerivation {
     sha256 = "1y4arp28807z28k9p69qsm0afn71cbwrpx2s3a9g7bxcpqbrnkzy";
   };
 
-  buildInputs = [ pciutils coreutils ];
+  buildInputs = [ coreutils ];
+  propagatedBuildInputs = [ bash pciutils ];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -19,11 +20,11 @@ stdenv.mkDerivation {
     chmod +x $out/bin/katifetch
   '';
 
-  meta = {
-    description = "Fast and customizable Neofetch alternative written in Bash";
-    homepage = "https://github.com/ximimoments/katifetch";
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
-    maintainers = with stdenv.lib.maintainers; [ ximimoments ];
-  };
+ meta = {
+  description = "Fast and customizable Neofetch alternative written in Bash";
+  homepage = "https://github.com/ximimoments/katifetch";
+  license = lib.licenses.mit;
+  platforms = lib.platforms.all;
+  maintainers = [];
+ };
 }
