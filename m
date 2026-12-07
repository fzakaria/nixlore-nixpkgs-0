From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny{,-desktop}: 4.12.8 -> 5.0.1
Date: Mon, 07 Dec 2026 18:23:58 +0000
Message-ID: <598868.patch.ceb57fbe33e6@nixpkgs.nixlore.dev>
In-Reply-To: <598868@nixpkgs.nixlore.dev>
References: <598868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598868/commits/ceb57fbe33e632f90e0bd85c17e60f86c2f2367d
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty big update upstream, replacing matrix-rust-sdk
entirely.
---
 pkgs/by-name/ci/cinny-desktop/package.nix   | 6 +++---
 pkgs/by-name/ci/cinny-unwrapped/package.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 430a0fa02492..4b01a358c000 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -21,18 +21,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cinny-desktop";
-  version = "4.12.8";
+  version = "5.0.1";
 
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vP5csQPRmfAuXY0enLVZJoY4uOSPm6OOJNKdRKuErDQ=";
+    hash = "sha256-VuFYyUWVj6c3xzAfOkgpWcO+3cnu38/P3mIGtw1uFQ4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src-tauri";
 
-  cargoHash = "sha256-1Ja4u+KZLrJBlUsTFaUTrZ3OOLb/ZdhpeXXQgZnw6nw=";
+  cargoHash = "sha256-oT8zrQIG2AoYWXz1STx6KFKWU+GS+N3YXyx37FbCp6c=";
 
   postPatch =
     let
diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
index 86d120e71e8f..16a7c31b04e8 100644
--- a/pkgs/by-name/ci/cinny-unwrapped/package.nix
+++ b/pkgs/by-name/ci/cinny-unwrapped/package.nix
@@ -7,17 +7,17 @@
 buildNpmPackage (finalAttrs: {
   pname = "cinny-unwrapped";
   # Remember to update cinny-desktop when bumping this version.
-  version = "4.12.8";
+  version = "5.0.1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "cinnyapp";
     repo = "cinny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lDb4j8u9OheobXNjA1Q/75r6JITn+wLgtgEX+aKl9nk=";
+    hash = "sha256-PGwYdkfNgLtATIGMKMGvY1txD6Ux8diyF/Nd+RNcYJ4=";
   };
 
-  npmDepsHash = "sha256-QnsU22wjiayk6cBmlk9NChmSET7t4xkBLeGxgFIJArs=";
+  npmDepsHash = "sha256-ghuuSkQS7X/Eykok2K0Q5u7cefK5F0O9IY2q1u6NxF8=";
 
   # Skip rebuilding native modules since they're not needed for the web app
   npmRebuildFlags = [
