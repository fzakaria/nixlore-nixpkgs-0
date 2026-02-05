From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] kissat: use finalAttrs
Date: Thu, 05 Feb 2026 08:32:55 +0000
Message-ID: <487163.patch.afc7fe685e7e@nixpkgs.nixlore.dev>
In-Reply-To: <487163@nixpkgs.nixlore.dev>
References: <487163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487163/commits/afc7fe685e7e687465b48553c1bb5f8fabbaa308
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d04ea3062555470d30c94a2f41c77c1dfddf43d)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ki/kissat/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ki/kissat/package.nix b/pkgs/by-name/ki/kissat/package.nix
index 136b6e1d6bc3..3535c5970ff8 100644
--- a/pkgs/by-name/ki/kissat/package.nix
+++ b/pkgs/by-name/ki/kissat/package.nix
@@ -23,14 +23,14 @@ let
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
 
@@ -87,9 +87,9 @@ stdenv.mkDerivation rec {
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
@@ -98,4 +98,4 @@ stdenv.mkDerivation rec {
   '';
 
   inherit meta;
-}
+})
