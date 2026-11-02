From: "Gabriel Santos" <gabrielsantosdesouza@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cocogitto: un-vendor libgit2 and libz, enable __structuredAttrs
Date: Mon, 02 Nov 2026 11:40:45 +0000
Message-ID: <582199.patch.2654d93164ae@nixpkgs.nixlore.dev>
In-Reply-To: <582199@nixpkgs.nixlore.dev>
References: <582199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582199/commits/2654d93164ae3ebc2d99b7064347aa5ced378c14
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cocogitto/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cocogitto/package.nix b/pkgs/by-name/co/cocogitto/package.nix
index c28b37b44f0d..eb95536d5358 100644
--- a/pkgs/by-name/co/cocogitto/package.nix
+++ b/pkgs/by-name/co/cocogitto/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  libz,
+  pkg-config,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
@@ -11,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cocogitto";
   version = "7.0.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cocogitto";
     repo = "cocogitto";
@@ -24,9 +28,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # and might be failing to create the test repository it works in.
   doCheck = false;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
 
-  buildInputs = [ libgit2 ];
+  buildInputs = [
+    libgit2
+    libz
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd cog \
