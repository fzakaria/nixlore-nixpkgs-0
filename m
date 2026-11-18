From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applesauce: fix build with system jemalloc
Date: Wed, 18 Nov 2026 11:51:18 +0000
Message-ID: <589896.patch.bdc54bc59ef6@nixpkgs.nixlore.dev>
In-Reply-To: <589896@nixpkgs.nixlore.dev>
References: <589896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589896/commits/bdc54bc59ef632ad3b9ab384aa02c95b35d4eb6d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ap/applesauce/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
index befea3fe4e15..10ff8abf0c72 100644
--- a/pkgs/by-name/ap/applesauce/package.nix
+++ b/pkgs/by-name/ap/applesauce/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  rust-jemalloc-sys,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-hpcPoNLQya4ufXbkbxzm1T3aUXyk1jdAiTrxKtfbQx8=";
 
+  buildInputs = [ rust-jemalloc-sys ];
+
   meta = {
     description = "Transparent compression for Apple File System Compression (AFSC)";
     homepage = "https://github.com/Dr-Emann/applesauce";
