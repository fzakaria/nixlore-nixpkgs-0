From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] unigine-tropics: modernize derivation
Date: Mon, 16 Mar 2026 16:09:11 +0000
Message-ID: <500442.patch.6779ea2e29c5@nixpkgs.nixlore.dev>
In-Reply-To: <500442@nixpkgs.nixlore.dev>
References: <500442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500442/commits/6779ea2e29c53d992de413c14e90ea05455cf244
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unigine-tropics/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/un/unigine-tropics/package.nix b/pkgs/by-name/un/unigine-tropics/package.nix
index 589d8b0e989c..851877b4401d 100644
--- a/pkgs/by-name/un/unigine-tropics/package.nix
+++ b/pkgs/by-name/un/unigine-tropics/package.nix
@@ -3,16 +3,14 @@
   fetchurl,
   pkgsi686Linux,
 }:
-let
-  version = "1.3";
-in
-pkgsi686Linux.stdenv.mkDerivation {
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "unigine-tropics";
-  inherit version;
+  version = "1.3";
 
   src = fetchurl {
-    url = "https://assets.unigine.com/d/Unigine_Tropics-${version}.run";
-    sha256 = "sha256-/eA1i42/PMcoBbUJIGS66j7QpZ13oPkOi1Y6Q27TikU=";
+    url = "https://assets.unigine.com/d/Unigine_Tropics-${finalAttrs.version}.run";
+    hash = "sha256-/eA1i42/PMcoBbUJIGS66j7QpZ13oPkOi1Y6Q27TikU=";
   };
 
   libPath = lib.makeLibraryPath [
@@ -86,4 +84,4 @@ pkgsi686Linux.stdenv.mkDerivation {
     ];
     mainProgram = "Tropics";
   };
-}
+})
