From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] kata-runtime: add zlib and openssl to buildInputs
Date: Sat, 10 Oct 2026 14:03:04 +0000
Message-ID: <572500.patch.156b9f9dd206@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/156b9f9dd206b2ee6af37ac45f8e3e253b14c0eb
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 3db54cff6f7e..e179a9d41d96 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -4,12 +4,14 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
+  openssl,
   pkg-config,
   protobuf,
   qemu_kvm,
   rustPlatform,
   stdenv,
   virtiofsd,
+  zlib,
 }:
 
 let
@@ -49,6 +51,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
   ];
 
+  buildInputs = [
+    openssl
+    zlib
+  ];
+
   # Cargo is invoked by the upstream Makefile
   dontCargoBuild = true;
   dontCargoInstall = true;
