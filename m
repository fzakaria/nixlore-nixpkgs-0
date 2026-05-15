From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-init: 0.3.4 -> 0.3.6
Date: Fri, 15 May 2026 01:00:34 +0000
Message-ID: <520289.patch.5a5b35b47b98@nixpkgs.nixlore.dev>
In-Reply-To: <520289@nixpkgs.nixlore.dev>
References: <520289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520289/commits/5a5b35b47b983c6598fab2ad3cc156ecbe5cac15
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nix-community/nix-init/compare/v0.3.4...v0.3.6

Changelog: https://github.com/nix-community/nix-init/blob/v0.3.6/CHANGELOG.md
---
 pkgs/by-name/ni/nix-init/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
index 5f9049a9e90e..01a47f690c73 100644
--- a/pkgs/by-name/ni/nix-init/package.nix
+++ b/pkgs/by-name/ni/nix-init/package.nix
@@ -9,6 +9,7 @@
   bzip2,
   libgit2,
   openssl,
+  sqlite,
   zlib,
   zstd,
   spdx-license-list-data,
@@ -26,16 +27,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-init";
-  version = "0.3.4";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nix-init";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tjVdiKaa6mGIkjvG6NYnKef9VBJS26FXHGjZ+Zxb0s0=";
+    hash = "sha256-9UEGGtNm5XpcBA/80v03XEunWshgM0M35TrJ79PQNG8=";
   };
 
-  cargoHash = "sha256-PUD3c/YnxYCVf/4C++MWxejHsLSS1ysWwiTRZVOp8Vc=";
+  cargoHash = "sha256-cRnyTuUIRUFPWUle7/bcqcZ9LjvhRuK2tF++hoMl+xs=";
 
   nativeBuildInputs = [
     curl
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     curl
     libgit2
     openssl
+    sqlite
     zlib
     zstd
   ];
@@ -79,6 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     GEN_ARTIFACTS = "artifacts";
     LIBGIT2_NO_VENDOR = true;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
     NIX = lib.getExe nix;
     NURL = lib.getExe nurl;
     ZSTD_SYS_USE_PKG_CONFIG = true;
