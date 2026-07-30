From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pike: 8.0.2042 -> 9.0.16
Date: Thu, 30 Jul 2026 09:37:50 +0000
Message-ID: <547363.patch.e4c264c07c49@nixpkgs.nixlore.dev>
In-Reply-To: <547363@nixpkgs.nixlore.dev>
References: <547363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547363/commits/e4c264c07c49c27f2f8c5f5e691d095e3e9e9903
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This 9.x drops pcre and supports pcre2 instead.
---
 pkgs/by-name/pi/pike/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
index 1a89fdd100cd..b6416dc81d52 100644
--- a/pkgs/by-name/pi/pike/package.nix
+++ b/pkgs/by-name/pi/pike/package.nix
@@ -10,7 +10,7 @@
   bison,
   flex,
   gmp,
-  pcre,
+  pcre2,
   nettle,
   libjpeg,
   libpng,
@@ -120,13 +120,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pike";
-  version = "8.0.2042";
+  version = "9.0.16";
 
   src = fetchFromGitHub {
     owner = "pikelang";
     repo = "Pike";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N/hwbH8hhG9v/PJKwvGgS/ttS4TRJeeV2zAcRNDVL4k=";
+    hash = "sha256-K3lRGaCkNkzdkSJrrjJkPf1qfwItiz6RpcyP6eoeZW8=";
   };
 
   nativeBuildInputs = [
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gmp
-    pcre
+    pcre2
     nettle
     libjpeg
     libpng
@@ -190,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [ "INSTALLARGS=--traditional" ];
 
-  passthru.updateScript = gitUpdater { allowedVersions = "^8\\..*"; };
+  passthru.updateScript = gitUpdater { allowedVersions = "^9\\..*"; };
 
   meta = {
     description = "Pike programming language";
