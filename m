From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gegl: enable strictDeps
Date: Mon, 13 Apr 2026 16:25:11 +0000
Message-ID: <509618.patch.3de61ea5e072@nixpkgs.nixlore.dev>
In-Reply-To: <509618@nixpkgs.nixlore.dev>
References: <509618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509618/commits/3de61ea5e0721aebe03e67bfd02f13c99f90384c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gegl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/gegl/package.nix b/pkgs/by-name/ge/gegl/package.nix
index d1da3ad9284f..b9251fd7ed4e 100644
--- a/pkgs/by-name/ge/gegl/package.nix
+++ b/pkgs/by-name/ge/gegl/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     gexiv2
     openexr
     suitesparse
+    vala
   ]
   ++ lib.optionals stdenv.cc.isClang [
     llvmPackages.openmp
@@ -94,6 +95,8 @@ stdenv.mkDerivation (finalAttrs: {
     babl
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dmrg=disabled" # not sure what that is
     "-Dsdl2=disabled"
