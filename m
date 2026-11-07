From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turbo-unwrapped: fix build with sys libs
Date: Sat, 07 Nov 2026 21:19:16 +0000
Message-ID: <584699.patch.1521b92662e8@nixpkgs.nixlore.dev>
In-Reply-To: <584699@nixpkgs.nixlore.dev>
References: <584699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584699/commits/1521b92662e88c5fb6405fb59fe14f08be46582e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 3403b1d0b8bd..84abbc3e09ab 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -6,10 +6,12 @@
   fetchFromGitHub,
   installShellFiles,
   llvmPackages,
+  pkg-config,
   protobuf,
   rustPlatform,
   xcbuild,
   zig_0_15,
+  zstd,
 }:
 let
   pname = "turbo-unwrapped";
@@ -43,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     capnproto
     installShellFiles
+    pkg-config
     protobuf
     zig_0_15.hook
   ]
@@ -54,6 +57,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xcbuild
   ];
 
+  buildInputs = [ zstd ];
+
   dontUseZigBuild = true;
   dontUseZigCheck = true;
   dontUseZigInstall = true;
