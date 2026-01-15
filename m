From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshoptimizer: fix cmakeFlags for optional dependencies
Date: Thu, 15 Jan 2026 17:24:12 +0000
Message-ID: <480427.patch.506a00b67f3d@nixpkgs.nixlore.dev>
In-Reply-To: <480427@nixpkgs.nixlore.dev>
References: <480427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480427/commits/506a00b67f3db304a50bf29a77c1fc6f2ca1a021
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point in the last few months the flags were changed and webp was
added.

Also bump the basis_universal dependency
---
 pkgs/by-name/me/meshoptimizer/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meshoptimizer/package.nix b/pkgs/by-name/me/meshoptimizer/package.nix
index b3cc0b98f0c9..b4720cb6444b 100644
--- a/pkgs/by-name/me/meshoptimizer/package.nix
+++ b/pkgs/by-name/me/meshoptimizer/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  libwebp,
   nix-update-script,
 }:
 
@@ -10,8 +11,8 @@ let
   basis_universal = fetchFromGitHub {
     owner = "zeux";
     repo = "basis_universal";
-    rev = "8903f6d69849fd782b72a551a4dd04a264434e20";
-    hash = "sha256-o3dCxAAkpMoNkvkM7qD75cPn/obDc/fJ8u7KLPm1G6g=";
+    rev = "88e813c46b3ff42e56ef947b3fa11eeee7a504b0";
+    hash = "sha256-8SQhORPPLBeynlRWjpkXxleo5pgkNmEIjcXbptuo8es=";
   };
 in
 stdenv.mkDerivation rec {
@@ -34,7 +35,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DMESHOPT_BUILD_GLTFPACK=ON"
-    "-DMESHOPT_BASISU_PATH=${basis_universal}"
+    "-DMESHOPT_GLTFPACK_BASISU_PATH=${basis_universal}"
+    "-DMESHOPT_GLTFPACK_LIBWEBP_PATH=${libwebp.src}"
   ]
   ++ lib.optional (!stdenv.hostPlatform.isStatic) "-DMESHOPT_BUILD_SHARED_LIBS:BOOL=ON";
 
