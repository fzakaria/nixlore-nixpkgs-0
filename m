From: "Quinn Edenfield" <quinn@qeden.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krunkit: 1.2.2 -> 1.3.2
Date: Thu, 02 Jul 2026 22:00:08 +0000
Message-ID: <537958.patch.c8d9891922cf@nixpkgs.nixlore.dev>
In-Reply-To: <537958@nixpkgs.nixlore.dev>
References: <537958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537958/commits/c8d9891922cf94c6835c57f9db7ed00f507b840c
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/libkrun/krunkit/compare/v1.2.2...v1.3.2
---
 pkgs/by-name/kr/krunkit/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
index 7ee265aa97bc..8048432093ba 100644
--- a/pkgs/by-name/kr/krunkit/package.nix
+++ b/pkgs/by-name/kr/krunkit/package.nix
@@ -14,18 +14,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "krunkit";
-  version = "1.2.2";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "libkrun";
     repo = "krunkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-43XqNofzKi310nhxTNo/Gj5didVa/u/gV05hglecLtk=";
+    hash = "sha256-aC/p+MoCG05hyADZaz+bbONLXTcR7uJIcMrZOn4Rjbg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-Yb2jyK4UBJCeVXSKl4UABnlMj+7SKpOIi49tD/itHYo=";
+    hash = "sha256-ptMqyCiIJsQfjFyislyc3pR0BGpwnu8Ba3OcQYLJPtM=";
   };
 
   nativeBuildInputs = [
@@ -52,15 +52,15 @@ stdenv.mkDerivation (finalAttrs: {
   dontStrip = true;
 
   passthru = {
-    tests.boot = callPackage ./boot-test.nix {
-      krunkit = finalAttrs.finalPackage;
-    };
+    tests.boot = lib.optional stdenv.isDarwin (
+      callPackage ./boot-test.nix { krunkit = finalAttrs.finalPackage; }
+    );
     updateScript = nix-update-script { };
   };
 
   meta = {
     description = "Launch configurable virtual machines with libkrun";
-    homepage = "https://github.com/containers/krunkit";
+    homepage = "https://github.com/libkrun/krunkit";
     license = lib.licenses.asl20;
     platforms = [ "aarch64-darwin" ];
     maintainers = with lib.maintainers; [ quinneden ];
