From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] gzip: use finalAttrs
Date: Sun, 28 Dec 2025 15:08:31 +0000
Message-ID: <474817.patch.0ef627abc9b2@nixpkgs.nixlore.dev>
In-Reply-To: <474817@nixpkgs.nixlore.dev>
References: <474817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474817/commits/0ef627abc9b2f7f1a13b4c7fab8a07a0d92b52a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 43983f9f0e380aa4b74315d69ae30e696236cb09)
---
 pkgs/tools/compression/gzip/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index b887294348c3..a9661f71339f 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -13,12 +13,12 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gzip";
   version = "1.14";
 
   src = fetchurl {
-    url = "mirror://gnu/gzip/${pname}-${version}.tar.xz";
+    url = "mirror://gnu/gzip/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
     hash = "sha256-Aae4gb0iC/32Ffl7hxj4C9/T9q3ThbmT3Pbv0U6MCsY=";
   };
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = directoryListingUpdater {
-      inherit pname version;
+      inherit (finalAttrs) pname version;
       url = "https://ftp.gnu.org/gnu/gzip/";
     };
   };
@@ -90,4 +90,4 @@ stdenv.mkDerivation rec {
 
     mainProgram = "gzip";
   };
-}
+})
