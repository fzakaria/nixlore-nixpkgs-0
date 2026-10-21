From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hinoirisetr: 1.6.3 -> 1.6.5
Date: Wed, 21 Oct 2026 21:41:41 +0000
Message-ID: <577034.patch.fe5b28dc20b3@nixpkgs.nixlore.dev>
In-Reply-To: <577034@nixpkgs.nixlore.dev>
References: <577034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577034/commits/fe5b28dc20b3cc1b2a80f041b7040a86f5d05c44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eab4a832d4907e05d22a3380feab834cdab3ead5)
---
 pkgs/by-name/hi/hinoirisetr/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hi/hinoirisetr/package.nix b/pkgs/by-name/hi/hinoirisetr/package.nix
index f81630e23e47..9f0edd91294a 100644
--- a/pkgs/by-name/hi/hinoirisetr/package.nix
+++ b/pkgs/by-name/hi/hinoirisetr/package.nix
@@ -3,14 +3,14 @@
   installShellFiles,
   lib,
   libnotify,
-  pandoc,
   patchelf,
   rustPlatform,
+  scdoc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hinoirisetr";
-  version = "1.6.3";
+  version = "1.6.5";
 
   __structuredAttrs = true;
 
@@ -19,15 +19,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "me";
     repo = "hinoirisetr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XgIeeVCnlntf2RopA6SMuFCgbqTlTEZv6V5ezjEHVKA=";
+    hash = "sha256-/76APHYDswc1rKIk9aiQcOOax+L0+2iuayqjqEMCBSU=";
   };
 
-  cargoHash = "sha256-lydS9TWb+Y1PPC7C3Mn6KNVX1fsooAcDKJeKMnXWZY0=";
+  cargoHash = "sha256-UX2Js2rrT6xBGe9CbgtqYF9F0tJdBYyiqjX5NpB09zc=";
 
   nativeBuildInputs = [
     installShellFiles
-    pandoc
     patchelf
+    scdoc
   ];
 
   buildInputs = [
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postBuild = ''
-    pandoc manpages/hinoirisetr.1.md -s -t man -o hinoirisetr.1
+    scdoc < manpages/hinoirisetr.1.sc > hinoirisetr.1
   '';
 
   postInstall = ''
