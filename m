From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liteparse: fix build with system libraries
Date: Tue, 17 Nov 2026 18:05:06 +0000
Message-ID: <589601.patch.99939ae1f29c@nixpkgs.nixlore.dev>
In-Reply-To: <589601@nixpkgs.nixlore.dev>
References: <589601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589601/commits/99939ae1f29c06a7e1ef5f960e5a98b2ea3cecc7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/liteparse/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
index fff3c3343de5..7b9d46c57eb6 100644
--- a/pkgs/by-name/li/liteparse/package.nix
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   fetchFromGitHub,
   fetchurl,
+  aws-lc,
   cmake,
   makeWrapper,
   nix-update-script,
@@ -13,6 +14,7 @@
   writableTmpDirAsHomeHook,
   leptonica,
   tesseract,
+  zstd,
 }:
 
 let
@@ -102,8 +104,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     tesseract
+    zstd
   ];
 
   cargoHash = "sha256-YjSQDsbvq5tCBi/tO6WhYiqTlkrhztw/X8mWkhLyey8=";
