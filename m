From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-lambda: fix build with system aws-lc and zstd
Date: Tue, 10 Nov 2026 02:04:16 +0000
Message-ID: <585864.patch.cc2355f67779@nixpkgs.nixlore.dev>
In-Reply-To: <585864@nixpkgs.nixlore.dev>
References: <585864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585864/commits/cc2355f67779d0d52631b51ba32004b69c2d18d5
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-lambda/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-lambda/package.nix b/pkgs/by-name/ca/cargo-lambda/package.nix
index a71ef9ced3a4..ecf7c6f9930b 100644
--- a/pkgs/by-name/ca/cargo-lambda/package.nix
+++ b/pkgs/by-name/ca/cargo-lambda/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   cacert,
   curl,
   rustPlatform,
@@ -9,6 +10,7 @@
   openssl,
   stdenv,
   zig,
+  zstd,
   nix-update-script,
 }:
 
@@ -33,7 +35,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     curl
