From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6Packages.qgpgme: propagate gpgmepp
Date: Fri, 19 Dec 2025 15:19:36 +0000
Message-ID: <472418.patch.50c498c0418a@nixpkgs.nixlore.dev>
In-Reply-To: <472418@nixpkgs.nixlore.dev>
References: <472418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472418/commits/50c498c0418ae7f04a0ceb79747edf53d4db5f8a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qgpgme/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qgpgme/default.nix b/pkgs/development/libraries/qgpgme/default.nix
index e8644c8ccb9e..0dccab277e1b 100644
--- a/pkgs/development/libraries/qgpgme/default.nix
+++ b/pkgs/development/libraries/qgpgme/default.nix
@@ -1,10 +1,8 @@
 {
   cmake,
   fetchurl,
-  gpgme,
   gpgmepp,
   lib,
-  libgpg-error,
   qtbase,
   stdenv,
   which,
@@ -24,12 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gpgme
-    gpgmepp
-    libgpg-error
     qtbase
   ];
 
+  propagatedBuildInputs = [
+    gpgmepp
+  ];
+
   dontWrapQtApps = true;
 
   meta = {
