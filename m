From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grails: modernize derivation
Date: Sun, 05 Apr 2026 19:06:22 +0000
Message-ID: <507031.patch.d1faa0bc739e@nixpkgs.nixlore.dev>
In-Reply-To: <507031@nixpkgs.nixlore.dev>
References: <507031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507031/commits/d1faa0bc739e5853308dfe29163ef36925fdff04
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grails/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grails/package.nix b/pkgs/by-name/gr/grails/package.nix
index 515442f90456..87b62ead520e 100644
--- a/pkgs/by-name/gr/grails/package.nix
+++ b/pkgs/by-name/gr/grails/package.nix
@@ -24,13 +24,13 @@ let
     ++ lib.optional (grailsJdk != null) grailsJdk
   );
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "grails";
   version = "7.0.0-M3";
 
   src = fetchurl {
-    url = "https://github.com/grails/grails-core/releases/download/v${version}/grails-${version}.zip";
-    sha256 = "sha256-BM3fxmf86o+Ob63bE9aSCBh2MlkIS4AsYj7CZr/PVWU=";
+    url = "https://github.com/grails/grails-core/releases/download/v${finalAttrs.version}/grails-${finalAttrs.version}.zip";
+    hash = "sha256-BM3fxmf86o+Ob63bE9aSCBh2MlkIS4AsYj7CZr/PVWU=";
   };
 
   nativeBuildInputs = [ unzip ];
@@ -67,4 +67,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.bjornfor ];
   };
-}
+})
