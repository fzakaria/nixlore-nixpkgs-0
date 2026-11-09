From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caesura: Link caesura against nixpkgs version of aws-lc
Date: Mon, 09 Nov 2026 16:24:44 +0000
Message-ID: <585558.patch.5651bef36441@nixpkgs.nixlore.dev>
In-Reply-To: <585558@nixpkgs.nixlore.dev>
References: <585558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585558/commits/5651bef36441cb8c60afcb31a31ab1484baae8a9
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caesura/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
index 18e5ad5ae4e4..c5b629911e92 100644
--- a/pkgs/by-name/ca/caesura/package.nix
+++ b/pkgs/by-name/ca/caesura/package.nix
@@ -7,6 +7,8 @@
   lame,
   makeBinaryWrapper,
   sox_ng,
+  pkg-config,
+  aws-lc,
 }:
 let
   runtimeDeps = [
@@ -28,8 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-/l4A1uI71aJsFwhST4xr/vrY3K2wmZHGeICk5Kq9C5g=";
 
+  buildInputs = [ aws-lc ];
   nativeBuildInputs = [
     makeBinaryWrapper
+    pkg-config
   ];
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
