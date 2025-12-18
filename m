From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk: 1.4.3 -> 1.4.4
Date: Thu, 18 Dec 2025 00:40:57 +0000
Message-ID: <471847.patch.f05653fe0d9a@nixpkgs.nixlore.dev>
In-Reply-To: <471847@nixpkgs.nixlore.dev>
References: <471847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471847/commits/f05653fe0d9a4833bf6c7f63b38bd06c213409b2
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rustdesk/rustdesk/releases/tag/1.4.4
---
 pkgs/by-name/ru/rustdesk/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index ea815b7bf2e9..c82c5dd04914 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -24,8 +24,10 @@
   libxkbcommon,
   libsciter,
   xdotool,
+  openssl,
   pam,
   pango,
+  perl,
   zlib,
   zstd,
   stdenv,
@@ -36,17 +38,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustdesk";
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-TCy1AyqBHqrIlip2ZqdzIaYHjIYddThI+YmbcQHaDqQ=";
+    hash = "sha256-o7jsVWiCkHaKFpAu27r/Lr1Q9g7uR/OYJdwsiQeDJUA=";
   };
 
-  cargoHash = "sha256-AOKsTPuq1VD6MR4z1K9l2Clbl8d/7IijTsnMRgBXvyw=";
+  cargoHash = "sha256-gd2vS+p+1QtOWZcRWJWahFGo5rFG+soqxx3vJYSYJUo=";
 
   patches = [
     ./make-build-reproducible.patch
@@ -67,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     copyDesktopItems
+    perl
     pkg-config
     rustPlatform.bindgenHook
     wrapGAppsHook3
@@ -96,6 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libopus
     libaom
     libxkbcommon
+    openssl
     pam
     pango
     zlib
