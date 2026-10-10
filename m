From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] kata-runtime: add cmake for libz-sys
Date: Sat, 10 Oct 2026 14:03:05 +0000
Message-ID: <572500.patch.ae53d04c1de4@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/ae53d04c1de432d18c7ec1861c8fac399cceb159
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index e179a9d41d96..023e7be41a6c 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -1,6 +1,7 @@
 # Derived from https://github.com/colemickens/nixpkgs-kubernetes
 {
   callPackage,
+  cmake,
   fetchFromGitHub,
   lib,
   nix-update-script,
@@ -11,7 +12,6 @@
   rustPlatform,
   stdenv,
   virtiofsd,
-  zlib,
 }:
 
 let
@@ -47,14 +47,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-wbMkdNZwvqjey33//iLUG7cVeO+iEexsDVmIW4gvV0o=";
 
   nativeBuildInputs = [
+    cmake
     pkg-config
     protobuf
   ];
 
-  buildInputs = [
-    openssl
-    zlib
-  ];
+  buildInputs = [ openssl ];
+
+  # cmake is only needed by the zlib-ng build of libz-sys
+  dontUseCmakeConfigure = true;
 
   # Cargo is invoked by the upstream Makefile
   dontCargoBuild = true;
