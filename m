From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proto: add aws-lc, zstd and openssl to fix build
Date: Fri, 13 Nov 2026 15:56:33 +0000
Message-ID: <587736.patch.e49c3aa97e43@nixpkgs.nixlore.dev>
In-Reply-To: <587736@nixpkgs.nixlore.dev>
References: <587736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587736/commits/e49c3aa97e434014c1a1014a99cc519bd37c75b6
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proto depends on the aws-lc-sys crate so it needs aws-lc to build.
Fixing that revealed that it also needs libzstd. We also don't need to
add libiconv for darwin, as this is now done in stdenv. On x86 it also
needs openssl.
---
 pkgs/by-name/pr/proto/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
index cd7838f60e29..dc1aebf50055 100644
--- a/pkgs/by-name/pr/proto/package.nix
+++ b/pkgs/by-name/pr/proto/package.nix
@@ -1,12 +1,13 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
-  libiconv,
+  aws-lc,
   makeBinaryWrapper,
+  openssl,
   pkg-config,
   perl,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,10 +23,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-01FRY1sNxEgajZPvFk9WIywvJwlKb5pTPQALhSZtZ0s=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-
+  buildInputs = [
+    aws-lc
+    zstd
+    openssl
   ];
+
   nativeBuildInputs = [
     makeBinaryWrapper
     pkg-config
