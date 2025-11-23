From: "Dmytro Onypko" <vaporif@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] downgrade clang
Date: Sun, 23 Nov 2025 17:09:36 +0000
Message-ID: <464324.patch.8577634754d1@nixpkgs.nixlore.dev>
In-Reply-To: <464324@nixpkgs.nixlore.dev>
References: <464324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464324/commits/8577634754d1d0b03a71c1c5c8ac7b6159461b5d
X-GitHub-Login: vaporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anchor/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
index 2041c3280ad4..a4f0149d20ca 100644
--- a/pkgs/by-name/an/anchor/package.nix
+++ b/pkgs/by-name/an/anchor/package.nix
@@ -6,9 +6,17 @@
   pkg-config,
   stdenv,
   udev,
+  llvmPackages_18,
 }:
 
-rustPlatform.buildRustPackage rec {
+let
+  # Use older clang for x86_64-darwin to support macOS < 14.0
+  stdenv' =
+    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
+    then llvmPackages_18.stdenv
+    else stdenv;
+in
+(rustPlatform.override { stdenv = stdenv'; }).buildRustPackage rec {
   pname = "anchor";
   version = "0.32.1";
 
@@ -25,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = lib.optionals stdenv'.hostPlatform.isLinux [
     udev
   ];
 
