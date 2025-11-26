From: "Michal Trybus" <komar007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protols: fix well-known types/imports support
Date: Wed, 26 Nov 2025 16:49:38 +0000
Message-ID: <465302.patch.efd21ac08bdb@nixpkgs.nixlore.dev>
In-Reply-To: <465302@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302/commits/efd21ac08bdb98660a7488c54806ce1911ae016c
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use a new feature of protols-0.13.1 to set a fallback well-known *.proto
files path to protobuf's include directory.
---
 pkgs/by-name/pr/protols/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/protols/package.nix b/pkgs/by-name/pr/protols/package.nix
index f9463a49fd19..4856ee653078 100644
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
 
   cargoHash = "sha256-q3GMizdBupQSMVCuRqLjuw0Mof1q3UYOdUBugmrTDMU=";
 
+  env.FALLBACK_INCLUDE_PATH = "${protobuf}/include";
+
   meta = {
     description = "Protocol Buffers language server written in Rust";
     homepage = "https://github.com/coder3101/protols";
