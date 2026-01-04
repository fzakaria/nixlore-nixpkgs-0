From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iniparser: fix cross compilation, enable strictDeps
Date: Sun, 04 Jan 2026 04:09:25 +0000
Message-ID: <476777.patch.3f19657b9091@nixpkgs.nixlore.dev>
In-Reply-To: <476777@nixpkgs.nixlore.dev>
References: <476777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476777/commits/3f19657b90912b5e616719b2a78d68956f494691
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when cross compiling, stdenv forces `doCheck = false` but does so at
such a late stage that it's only reflected in `finalAttrs.finalPackage.doCheck`,
not the usual `finalAttrs.doCheck`.
---
 pkgs/by-name/in/iniparser/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/iniparser/package.nix b/pkgs/by-name/in/iniparser/package.nix
index d467ca283448..260dfdf1887f 100644
--- a/pkgs/by-name/in/iniparser/package.nix
+++ b/pkgs/by-name/in/iniparser/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
   ];
   doCheck = true;
   nativeCheckInputs = [
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -sv $out/include/iniparser/*.h $out/include/
   '';
 
+  strictDeps = true;
+
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
