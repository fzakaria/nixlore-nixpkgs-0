From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rescrobbled: remove dash dependency
Date: Fri, 11 Dec 2026 02:48:10 +0000
Message-ID: <600598.patch.3042e04aded2@nixpkgs.nixlore.dev>
In-Reply-To: <600598@nixpkgs.nixlore.dev>
References: <600598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600598/commits/3042e04aded231c51e348dd1b475aa966267dd01
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72ce009c6aaa77a96a51c0aa3c054fc5e6629c8b)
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
