From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepcb: 2.0.0 -> 2.1.1
Date: Sun, 14 Jun 2026 15:29:13 +0000
Message-ID: <531694.patch.3c440eedc9f8@nixpkgs.nixlore.dev>
In-Reply-To: <531694@nixpkgs.nixlore.dev>
References: <531694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531694/commits/3c440eedc9f8055bd50117c55180a7b2381b5640
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update package and fix compilation problems.
---
 pkgs/by-name/li/librepcb/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/librepcb/package.nix b/pkgs/by-name/li/librepcb/package.nix
index 7a371b701c5d..db4e40b178a7 100644
--- a/pkgs/by-name/li/librepcb/package.nix
+++ b/pkgs/by-name/li/librepcb/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "librepcb";
-  version = "2.0.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "librepcb";
     repo = "librepcb";
     rev = version;
-    hash = "sha256-8hMPrpqwGNYXUTJGL/CMSP+Sjv5F6ZTkJHqauuOxwTw=";
+    hash = "sha256-UcX4r2TxinL2S3tPIiYRsPpYmKzdAx3Al0irkbXf5/g=";
     fetchSubmodules = true;
   };
 
@@ -38,13 +38,13 @@ stdenv.mkDerivation rec {
   cargoDeps1 = rustPlatform.fetchCargoVendor {
     inherit src;
     cargoRoot = "libs/librepcb/rust-core";
-    hash = "sha256-1td3WjxbDq2lX7c0trpYRhO82ChNAG/ZABBRsekYtq4=";
+    hash = "sha256-1wHk8ynP3VnkypwY/C7nikfMSF0qU0L+CbBKoVxjlEc=";
   };
 
   cargoDeps2 = rustPlatform.fetchCargoVendor {
     inherit src;
     cargoRoot = "libs/slint";
-    hash = "sha256-DYcKoaOXYFvAi5VyWdhli73s7qrypeXmzGJNhVzcWtY=";
+    hash = "sha256-UX/7a0hzFBmPZKufcDKcICrXEM+rKcvqEq2pg1riBxo=";
   };
 
   postPatch = ''
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     [source.crates-io]
     replace-with = "vendored-sources"
     [source.vendored-sources]
-    directory = "${cargoDeps1}"
+    directory = "${cargoDeps1}/source-registry-0"
     EOF
 
     # Set up cargo config for the second Rust library
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     [source.crates-io]
     replace-with = "vendored-sources"
     [source.vendored-sources]
-    directory = "${cargoDeps2}"
+    directory = "${cargoDeps2}/source-registry-0"
     EOF
   '';
 
