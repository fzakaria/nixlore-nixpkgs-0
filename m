From: "Dmytro Onypko" <vaporif@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] simplify
Date: Sun, 23 Nov 2025 17:09:37 +0000
Message-ID: <464324.patch.57931e167e4c@nixpkgs.nixlore.dev>
In-Reply-To: <464324@nixpkgs.nixlore.dev>
References: <464324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464324/commits/57931e167e4c9b7a05e40f804973b9c19ac92133
X-GitHub-Login: vaporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anchor/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/an/anchor/package.nix b/pkgs/by-name/an/anchor/package.nix
index a4f0149d20ca..1a506467315c 100644
--- a/pkgs/by-name/an/anchor/package.nix
+++ b/pkgs/by-name/an/anchor/package.nix
@@ -6,17 +6,9 @@
   pkg-config,
   stdenv,
   udev,
-  llvmPackages_18,
 }:
 
-let
-  # Use older clang for x86_64-darwin to support macOS < 14.0
-  stdenv' =
-    if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-    then llvmPackages_18.stdenv
-    else stdenv;
-in
-(rustPlatform.override { stdenv = stdenv'; }).buildRustPackage rec {
+rustPlatform.buildRustPackage rec {
   pname = "anchor";
   version = "0.32.1";
 
@@ -33,7 +25,7 @@ in
     pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv'.hostPlatform.isLinux [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     udev
   ];
 
@@ -53,5 +45,6 @@ in
     license = licenses.asl20;
     maintainers = with maintainers; [ Denommus ];
     mainProgram = "anchor";
+    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 }
