From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pumpkin: fix build with system zstd
Date: Fri, 13 Nov 2026 14:16:55 +0000
Message-ID: <587698.patch.8c22c8076a4e@nixpkgs.nixlore.dev>
In-Reply-To: <587698@nixpkgs.nixlore.dev>
References: <587698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587698/commits/8c22c8076a4e8fec9fcafe344808aeaa25f30293
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pu/pumpkin/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index a4bb21fec88b..c31ce6edc9f4 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
   nix-update-script,
   nixosTests,
 }:
@@ -20,6 +22,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-AgIPV5zexoA4OqTS4navDQM0U29Tg63JPnIjPrI4ssA=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   cargoBuildFlags = [
     "--package"
     "pumpkin"
@@ -32,12 +39,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   doCheck = true;
+  # ice_socket_uses_the_shared_udp_port binds a UDP socket on 127.0.0.1
+  __darwinAllowLocalNetworking = true;
 
   env = {
     # reduce peak RAM usage during the build
     CARGO_PROFILE_RELEASE_LTO = "thin";
     # split codegen into more units (should reduce memory peak)
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
+    # rustc overflows its default 8 MiB stack on pumpkin-data's large generated matches
+    RUST_MIN_STACK = 67108864;
   };
 
   passthru = {
