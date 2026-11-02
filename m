From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] frankenphp: 1.12.7 -> 1.13.2
Date: Mon, 02 Nov 2026 14:32:50 +0000
Message-ID: <582254.patch.411d6f653380@nixpkgs.nixlore.dev>
In-Reply-To: <582254@nixpkgs.nixlore.dev>
References: <582254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582254/commits/411d6f653380d74e0436a295f8f20c8713d79292
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/php/frankenphp/releases/tag/v1.13.2

Fixes GHSA-6q3j-62j9-f9hh
Fixes GHSA-fq24-r53r-xcx3
Fixes GHSA-ccgp-ch9h-533f
Fixes GHSA-4gfw-9v29-gp9h

(cherry picked from commit 7b408c0bb1058c3300f3c78a27d392b964649485)
---
 pkgs/by-name/fr/frankenphp/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index 06aea4fcac31..e4ad1ee794ea 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   php,
   brotli,
@@ -28,15 +28,15 @@ let
   phpConfig = "${phpUnwrapped.dev}/bin/php-config";
   pieBuild = stdenv.hostPlatform.isMusl;
 in
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.12.7";
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UDxtI/+QSBRLZouHD3Lxdg4GFpU8tqybyPMvWpP/FA0=";
+    hash = "sha256-f9kDrUmlNXntEZepM7bCjeOpM9yW7yGu5c3Vu6W+SsY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
   # frankenphp requires C code that would be removed with `go mod tidy`
   # https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-RXD7mJIV7cgo1YG8ECepuWtvIiOHbcZ1by/noaQZVFI=";
+  vendorHash = "sha256-ELSec+c6jITKWazfPNHdGExnXcupvSEwx/X2Tx7GQIU=";
 
   buildInputs = [
     phpUnwrapped
