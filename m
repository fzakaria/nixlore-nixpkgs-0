From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuicr: fix build with sys lib
Date: Sun, 08 Nov 2026 17:37:39 +0000
Message-ID: <585017.patch.c805633012b1@nixpkgs.nixlore.dev>
In-Reply-To: <585017@nixpkgs.nixlore.dev>
References: <585017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585017/commits/c805633012b1cd8cd2efa2a45b52e50251ef3e4b
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuicr/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
index c39065b8c5f0..21ad711ea6d3 100644
--- a/pkgs/by-name/tu/tuicr/package.nix
+++ b/pkgs/by-name/tu/tuicr/package.nix
@@ -4,7 +4,10 @@
   fetchFromGitHub,
   gitMinimal,
   versionCheckHook,
+  libgit2,
   nix-update-script,
+  oniguruma,
+  pkg-config,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,6 +25,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-+HbzMHq3OCuF+RCGXaLSbN4+xcFTYyKUI54advFKcEU=";
 
+  buildInputs = [
+    libgit2
+    oniguruma
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
   nativeCheckInputs = [
     gitMinimal
   ];
