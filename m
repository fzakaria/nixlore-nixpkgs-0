From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo-lang: Add missing dependencies
Date: Tue, 10 Nov 2026 13:37:01 +0000
Message-ID: <586093.patch.77f794bfba5b@nixpkgs.nixlore.dev>
In-Reply-To: <586093@nixpkgs.nixlore.dev>
References: <586093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586093/commits/77f794bfba5bef5f1b3b01aecae5540de6773108
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570938 (aws-lc)
Part of: #570943 (openssl)
---
 pkgs/by-name/ca/cairo-lang/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ca/cairo-lang/package.nix b/pkgs/by-name/ca/cairo-lang/package.nix
index 6b2716919618..fcd6cca98433 100644
--- a/pkgs/by-name/ca/cairo-lang/package.nix
+++ b/pkgs/by-name/ca/cairo-lang/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   rustfmt,
   perl,
+  pkg-config,
+  aws-lc,
+  openssl,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # openssl crate requires perl during build process
   nativeBuildInputs = [
     perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    openssl
   ];
 
   nativeCheckInputs = [
