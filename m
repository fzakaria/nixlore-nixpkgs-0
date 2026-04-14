From: "Nicole Venner" <nvenner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] emissary: fix irrelavent nix expressions for building the package
Date: Tue, 14 Apr 2026 17:18:57 +0000
Message-ID: <510027.patch.619eb8dc98ff@nixpkgs.nixlore.dev>
In-Reply-To: <510027@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027/commits/619eb8dc98ff2a6a2a5c228fffebc442b52229bf
X-GitHub-Login: cappuccinocosmico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emissary/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
index 73bb41271229..980ed5a80ea7 100644
--- a/pkgs/by-name/em/emissary/package.nix
+++ b/pkgs/by-name/em/emissary/package.nix
@@ -25,19 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isLinux [
-    makeWrapper
   ];
-
   buildInputs = [
     openssl
     fontconfig
-  ]
-  ++ lib.optionals stdenv.targetPlatform.isLinux [
-    libx11
-    libxkbcommon
-    wayland
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -57,7 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/eepnet/emissary/releases/tag/${finalAttrs.version}";
     description = "Rust implementation of the I2P protocol stack";
     homepage = "https://eepnet.github.io/emissary/";
-    license = lib.licenses.mit; # https://github.com/eepnet/emissary/blob/master/LICENSE (found an apache2 as well but thats for https://github.com/altonen/emissary/commit/c4a1c849ebfceba892adce53f512f1f099721de2)
+    license = lib.licenses.mit; # https://github.com/eepnet/emissary/blob/master/LICENSE (found an apache2 as well but thats for https://github.com/eepnet/emissary/commit/c4a1c849ebfceba892adce53f512f1f099721de2)
     mainProgram = "emissary-cli";
     maintainers = [
       lib.maintainers.N4CH723HR3R
