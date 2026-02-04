From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] kissat: use finalAttrs
Date: Wed, 04 Feb 2026 14:40:43 +0000
Message-ID: <486938.patch.5d04ea306255@nixpkgs.nixlore.dev>
In-Reply-To: <486938@nixpkgs.nixlore.dev>
References: <486938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486938/commits/5d04ea3062555470d30c94a2f41c77c1dfddf43d
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kissat/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kissat/package.nix b/pkgs/by-name/ki/kissat/package.nix
index d4f113a724dd..1983bc6b312e 100644
--- a/pkgs/by-name/ki/kissat/package.nix
+++ b/pkgs/by-name/ki/kissat/package.nix
@@ -26,14 +26,14 @@ let
     homepage = "https://fmv.jku.at/kissat";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kissat";
   version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "arminbiere";
     repo = "kissat";
-    rev = "rel-${version}";
+    rev = "rel-${finalAttrs.version}";
     sha256 = "sha256-hgB1U2Pmh1hEyNA3ej3fXxxf0YjCRgtOuSddRl6s0eo=";
   };
 
@@ -90,9 +90,9 @@ stdenv.mkDerivation rec {
     libdir=${placeholder "lib"}/lib
     includedir=\''${prefix}/include
 
-    Name: ${pname}
+    Name: ${finalAttrs.pname}
     Description: ${meta.description}
-    Version: ${version}
+    Version: ${finalAttrs.version}
     Libs: -L\''${libdir} -lkissat
     Cflags: -I\''${includedir}
     EOF
@@ -101,4 +101,4 @@ stdenv.mkDerivation rec {
   '';
 
   inherit meta;
-}
+})
