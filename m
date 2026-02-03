From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vkdt: 0.9.1 -> 1.0.0
Date: Tue, 03 Feb 2026 19:34:35 +0000
Message-ID: <486657.patch.f66cafeb672f@nixpkgs.nixlore.dev>
In-Reply-To: <486657@nixpkgs.nixlore.dev>
References: <486657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486657/commits/f66cafeb672f2bc5eae2aaa1cb1cb41af8d6cbc3
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkdt/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vk/vkdt/package.nix b/pkgs/by-name/vk/vkdt/package.nix
index 2cbfa162f489..384ee325bb14 100644
--- a/pkgs/by-name/vk/vkdt/package.nix
+++ b/pkgs/by-name/vk/vkdt/package.nix
@@ -30,11 +30,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vkdt";
-  version = "0.9.1";
+  version = "1.0.0";
 
   src = fetchurl {
     url = "https://github.com/hanatos/${pname}/releases/download/${version}/${pname}-${version}.tar.xz";
-    hash = "sha256-+oVPZRI01IxMSPXOjvUXJutYXftQM7GxwVLG8wqoaY4=";
+    hash = "sha256-oLJ5IlWOJoe2vUBaI9nyAhfjuw/lF63ZCdhMSF5D0pE=";
   };
 
   cargoRoot = "src/pipe/modules/i-raw/rawloader-c";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version;
     inherit src cargoRoot;
-    hash = "sha256-DTC9I4y01bofjgjuGn5asyxhin1yrO6JlASGZtq8z60=";
+    hash = "sha256-8+gJVe9A1w9VlQpKjVnO/ZX44GKvh4yXKlGf4HqyW2M=";
   };
 
   strictDeps = true;
@@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "DESTDIR=$(out)"
     "prefix="
+    "VKDT_USE_MCRAW=false" # TODO: support mcraw
   ];
 
   passthru.tests.version = testers.testVersion {
