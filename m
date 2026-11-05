From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lumen: fix build by adding system libs
Date: Thu, 05 Nov 2026 14:48:03 +0000
Message-ID: <583644.patch.e7e407330158@nixpkgs.nixlore.dev>
In-Reply-To: <583644@nixpkgs.nixlore.dev>
References: <583644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583644/commits/e7e40733015806346de6cd8d8567d0718a9a18f1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/lu/lumen/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lu/lumen/package.nix b/pkgs/by-name/lu/lumen/package.nix
index 331ab3633049..c437cf7ec357 100644
--- a/pkgs/by-name/lu/lumen/package.nix
+++ b/pkgs/by-name/lu/lumen/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   pkg-config,
+  libgit2,
   openssl,
   fzf,
   mdcat,
@@ -25,15 +26,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ZXw7KEvf1sUHWIM5R4Th2SmekTX6rGXznAq3mtcf3Zo=";
 
-  # use the non-vendored openssl
-  env.OPENSSL_NO_VENDOR = 1;
-
   nativeBuildInputs = [
     makeWrapper
     pkg-config
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+  ];
 
   postFixup = ''
     wrapProgram $out/bin/lumen --prefix PATH : ${
