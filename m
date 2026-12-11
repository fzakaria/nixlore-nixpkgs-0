From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rescrobbled: remove dash dependency
Date: Fri, 11 Dec 2026 01:50:09 +0000
Message-ID: <600584.patch.72ce009c6aaa@nixpkgs.nixlore.dev>
In-Reply-To: <600584@nixpkgs.nixlore.dev>
References: <600584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600584/commits/72ce009c6aaa77a96a51c0aa3c054fc5e6629c8b
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rescrobbled/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/rescrobbled/package.nix b/pkgs/by-name/re/rescrobbled/package.nix
index 3c9495fb8dc9..c95b795f4ecc 100644
--- a/pkgs/by-name/re/rescrobbled/package.nix
+++ b/pkgs/by-name/re/rescrobbled/package.nix
@@ -1,15 +1,12 @@
 {
   lib,
-  dash,
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
   openssl,
   dbus,
 }:
-
 rustPlatform.buildRustPackage (finalAttrs: {
-
   pname = "rescrobbled";
   version = "0.10.0";
 
@@ -31,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch = ''
     # Required for tests
-    substituteInPlace src/filter.rs --replace-fail '#!/usr/bin/env sh' '#!${dash}/bin/dash'
+    substituteInPlace src/filter.rs --replace-warn '#!/usr/bin/env sh' '#!/bin/sh'
   '';
 
   postInstall = ''
