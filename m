From: "Michal Trybus" <komar007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protols: fix well-known types/imports support
Date: Sat, 06 Dec 2025 04:08:45 +0000
Message-ID: <468321.patch.48ce2d344e23@nixpkgs.nixlore.dev>
In-Reply-To: <468321@nixpkgs.nixlore.dev>
References: <468321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468321/commits/48ce2d344e230b9ae038fe3cae6f52504e368faa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a new feature of protols-0.13.1 to set a fallback well-known *.proto
files path to protobuf's include directory.

(cherry picked from commit efd21ac08bdb98660a7488c54806ce1911ae016c)
---
 pkgs/by-name/pr/protols/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/protols/package.nix b/pkgs/by-name/pr/protols/package.nix
index 029a77ed1a56..b8a2c5cf2685 100644
--- a/pkgs/by-name/pr/protols/package.nix
+++ b/pkgs/by-name/pr/protols/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  protobuf,
   rustPlatform,
   fetchFromGitHub,
 }:
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-10DU8/j9+LvT42r4Hyk0kdgQHEtDrZ4FZBQwlSGapPw=";
 
+  env.FALLBACK_INCLUDE_PATH = "${protobuf}/include";
+
   meta = {
     description = "Protocol Buffers language server written in Rust";
     homepage = "https://github.com/coder3101/protols";
