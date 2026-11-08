From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apkeep: use system aws-lc and zstd
Date: Sun, 08 Nov 2026 12:10:32 +0000
Message-ID: <584919.patch.dfe6de4be0bd@nixpkgs.nixlore.dev>
In-Reply-To: <584919@nixpkgs.nixlore.dev>
References: <584919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584919/commits/dfe6de4be0bd7df1f795424988a74a7f9e1df23a
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ap/apkeep/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ap/apkeep/package.nix b/pkgs/by-name/ap/apkeep/package.nix
index 5d2e281a9d8e..5e559aac6389 100644
--- a/pkgs/by-name/ap/apkeep/package.nix
+++ b/pkgs/by-name/ap/apkeep/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  aws-lc,
   fetchCrate,
   rustPlatform,
   openssl,
   pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,7 +28,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
+    zstd
   ];
 
   meta = {
