From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jsoncpp: fix build with secure memory
Date: Tue, 05 May 2026 09:41:50 +0000
Message-ID: <516800.patch.7b42e5eb9970@nixpkgs.nixlore.dev>
In-Reply-To: <516800@nixpkgs.nixlore.dev>
References: <516800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516800/commits/7b42e5eb9970f7a56f7566e055a9109d00892c7f
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jsoncpp changed the secure memory definition
with 1.9.7 and made it possible to enable it directly
via cmake.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/js/jsoncpp/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/js/jsoncpp/package.nix b/pkgs/by-name/js/jsoncpp/package.nix
index 973cffb3a41c..dcdd318a49fe 100644
--- a/pkgs/by-name/js/jsoncpp/package.nix
+++ b/pkgs/by-name/js/jsoncpp/package.nix
@@ -35,10 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     export sourceRoot=${finalAttrs.src.name}
   '';
 
-  postPatch = lib.optionalString secureMemory ''
-    sed -i 's/#define JSONCPP_USING_SECURE_MEMORY 0/#define JSONCPP_USING_SECURE_MEMORY 1/' include/json/version.h
-  '';
-
   nativeBuildInputs = [
     cmake
     python3
@@ -46,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    "-DJSONCPP_USE_SECURE_MEMORY=${if secureMemory then "ON" else "OFF"}"
     "-DBUILD_SHARED_LIBS=ON"
     "-DBUILD_OBJECT_LIBS=OFF"
     "-DJSONCPP_WITH_CMAKE_PACKAGE=ON"
