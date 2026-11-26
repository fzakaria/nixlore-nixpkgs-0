From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-init: 0.3.6 -> 0.3.7
Date: Thu, 26 Nov 2026 00:29:01 +0000
Message-ID: <593362.patch.b169cd246f8e@nixpkgs.nixlore.dev>
In-Reply-To: <593362@nixpkgs.nixlore.dev>
References: <593362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593362/commits/b169cd246f8e47ccc8e27dc2cea632abba726826
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nix-community/nix-init/compare/v0.3.6...v0.3.7

Changelog: https://github.com/nix-community/nix-init/blob/v0.3.7/CHANGELOG.md
---
 pkgs/by-name/ni/nix-init/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
index 01a47f690c73..6c3c269e4ff6 100644
--- a/pkgs/by-name/ni/nix-init/package.nix
+++ b/pkgs/by-name/ni/nix-init/package.nix
@@ -6,6 +6,7 @@
   curl,
   installShellFiles,
   pkg-config,
+  aws-lc,
   bzip2,
   libgit2,
   openssl,
@@ -27,16 +28,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-init";
-  version = "0.3.6";
+  version = "0.3.7";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nix-init";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9UEGGtNm5XpcBA/80v03XEunWshgM0M35TrJ79PQNG8=";
+    hash = "sha256-qmICSRSOSDgvJxVBOrquQM9zytxDb8hL5wJY8Ea4sCk=";
   };
 
-  cargoHash = "sha256-cRnyTuUIRUFPWUle7/bcqcZ9LjvhRuK2tF++hoMl+xs=";
+  cargoHash = "sha256-ZOw+cGVOSLEm+A+1WFf7sYz1qal5jZpU1CMHvKm1fH4=";
 
   nativeBuildInputs = [
     curl
@@ -45,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     bzip2
     curl
     libgit2
@@ -80,11 +82,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     GEN_ARTIFACTS = "artifacts";
-    LIBGIT2_NO_VENDOR = true;
-    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
     NIX = lib.getExe nix;
     NURL = lib.getExe nurl;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
   nativeInstallCheckInputs = [ versionCheckHook ];
