From: "TheK0tYaRa" <thek0tyara.alod123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex version bump to 0.111.0
Date: Sat, 07 Mar 2026 21:55:11 +0000
Message-ID: <497713.patch.2f022e6d9ed7@nixpkgs.nixlore.dev>
In-Reply-To: <497713@nixpkgs.nixlore.dev>
References: <497713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497713/commits/2f022e6d9ed79a8c0007fabff31d7ad8d2526c4c
X-GitHub-Login: TheK0tYaRa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 38cf10a4911f..62dc0e113390 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -18,18 +18,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.92.0";
+  version = "0.111.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     tag = "rust-v${finalAttrs.version}";
-    hash = "sha256-m/g+5wdehyaHDw6i5vik4HXiisY/iWFtPX0gKjCFPNY=";
+    hash = "sha256-hdR70BhiMg9G/ibLCeHnRSY3PcGZDv0vnqBCbzSRD6I=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-fuT8vPb9/7fZam129nR6y+r+3j46WBhlf73Htkcjpzc=";
+  cargoHash = "sha256-h+TIwNz+A6aYcMACWl//LiavABITZxwYa4CvawR/0RQ=";
 
   nativeBuildInputs = [
     clang
@@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libclang
     openssl
+    libcap
   ];
 
   # NOTE: set LIBCLANG_PATH so bindgen can locate libclang, and adjust
@@ -59,6 +60,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "-Wno-error=character-conversion"
       ]
     );
+    CARGO_PROFILE_RELEASE_LTO = "thin"; # fat lto uses way more ram at build time for no noticeable benefit.
+    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "8";
   };
 
   # NOTE: part of the test suite requires access to networking, local shells,
