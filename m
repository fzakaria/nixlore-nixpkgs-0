From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.36.04 -> 6.36.06
Date: Mon, 25 Aug 2025 21:59:26 +0000
Message-ID: <436912.patch.e6c70d188f54@nixpkgs.nixlore.dev>
In-Reply-To: <436912@nixpkgs.nixlore.dev>
References: <436912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436912/commits/e6c70d188f5448b5c8b4a5573288c69250fe299a
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, update the used tbb from `tbb` (2020) to `tbb_2022`.
---
 pkgs/by-name/ro/root/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index 73dfb559ac31..ff21f8608b7a 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -46,13 +46,13 @@
   patchRcPathCsh,
   patchRcPathFish,
   patchRcPathPosix,
-  tbb,
+  tbb_2022,
   xrootd,
 }:
 
 stdenv.mkDerivation rec {
   pname = "root";
-  version = "6.36.02";
+  version = "6.36.04";
 
   passthru = {
     tests = import ./tests { inherit callPackage; };
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
-    hash = "sha256-UQ1nezOsfKSKoNcSvbiNg1of9qN074bxoeFo+ieetHA=";
+    hash = "sha256-zGNn2PVjxtSco0wJ0LU8sPQaUo22+GrxEf12dEzaRZY=";
   };
 
   clad_src = fetchFromGitHub {
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
     patchRcPathPosix
     pcre2
     python3
-    tbb
+    tbb_2022
     xrootd
     xxHash
     xz
