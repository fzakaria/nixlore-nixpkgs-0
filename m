From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pakcs: 3.7.2 -> 3.9.0
Date: Thu, 24 Sep 2026 20:38:10 +0000
Message-ID: <566635.patch.278161c70810@nixpkgs.nixlore.dev>
In-Reply-To: <566635@nixpkgs.nixlore.dev>
References: <566635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566635/commits/278161c70810c010471140e340830a8cddc985c4
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes old stale src URL
---
 pkgs/development/compilers/pakcs/default.nix | 23 +++++---------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
index 612109d6e2c3..ba486d1d0c6c 100644
--- a/pkgs/development/compilers/pakcs/default.nix
+++ b/pkgs/development/compilers/pakcs/default.nix
@@ -16,17 +16,16 @@
   gnutar,
   coreutils,
   sqlite,
+  gettext,
 }:
 
 let
   pname = "pakcs";
-  version = "3.7.2";
+  version = "3.9.0";
 
-  # Don't switch to "Current release" without a reason, because its
-  # source updates without version bump. Prefer last from "Older releases" instead.
   src = fetchurl {
-    url = "https://www.informatik.uni-kiel.de/~pakcs/download/pakcs-${version}-src.tar.gz";
-    hash = "sha256-ZfQUgFqmPPCeDx/T5G/JdvYDq/7XbvsgxPcEX4y9HZ4=";
+    url = "https://www.curry-lang.org/pakcs/download/pakcs-${version}-src.tar.gz";
+    hash = "sha256-uiWlHJsiy1o4CQOZBa69YJacjhFBap1mSlhxEMtUDKI=";
   };
 
   curry-frontend =
@@ -38,17 +37,6 @@ let
             inherit src;
             postUnpack = "sourceRoot+=/frontend";
           }))
-          (haskell.lib.compose.appendPatch
-            # mtl 2.3 compatibility has been fixed upstream but it's not in
-            # the release yet
-            (
-              fetchpatch2 {
-                name = "fix-mtl-2.3.patch";
-                url = "https://git.ps.informatik.uni-kiel.de/curry/curry-frontend/-/commit/3b26d2826141fee676da07939c2929a049279b70.diff";
-                hash = "sha256-R3XjoUzAwTvDoUEAIIjmrSh2r4RHMqe00RMIs+7jFPY=";
-              }
-            )
-          )
         ];
       };
     }).curry-frontend;
@@ -61,6 +49,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     which
     makeWrapper
+    gettext
   ];
 
   makeFlags = [
@@ -116,7 +105,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://www.informatik.uni-kiel.de/~pakcs/";
+    homepage = "https://www.curry-lang.org/pakcs";
     description = "Implementation of the multi-paradigm declarative language Curry";
     license = lib.licenses.bsd3;
 
