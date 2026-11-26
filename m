From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] openscad-unstable: remove duplicate stdenv
Date: Thu, 26 Nov 2026 19:48:25 +0000
Message-ID: <593792.patch.3a10039afd81@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792/commits/3a10039afd81e3d429434ea4a8e7a4a4f72eddcd
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index f4196ef4b4d2..48f18dd4026c 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   clangStdenv,
   llvmPackages,
   fetchFromGitHub,
@@ -142,7 +141,7 @@ clangStdenv.mkDerivation rec {
   ];
 
   # tests rely on sysprof which is not available on darwin
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = !clangStdenv.hostPlatform.isDarwin;
 
   # remove unused submodules, to ensure correct dependency usage
   postUnpack = ''
@@ -160,7 +159,7 @@ clangStdenv.mkDerivation rec {
     sed -e '/find_path(VENV_BIN_PATH /d' -i tests/cmake/ImageCompare.cmake
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postInstall = lib.optionalString clangStdenv.hostPlatform.isDarwin ''
     mkdir $out/Applications
     mv $out/bin/*.app $out/Applications
     rm $out/bin/* || true
