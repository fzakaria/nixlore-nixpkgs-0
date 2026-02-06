From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen-vlsi: 1.5.315 -> 1.5.316
Date: Fri, 06 Feb 2026 16:52:49 +0000
Message-ID: <487692.patch.d043e63d8fe2@nixpkgs.nixlore.dev>
In-Reply-To: <487692@nixpkgs.nixlore.dev>
References: <487692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487692/commits/d043e63d8fe2eb43e7a740475fd28216d3f92f93
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add passthru.updateScript for automated updates
---
 pkgs/by-name/ne/netgen-vlsi/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
index 8992ffddc133..154f4435b534 100644
--- a/pkgs/by-name/ne/netgen-vlsi/package.nix
+++ b/pkgs/by-name/ne/netgen-vlsi/package.nix
@@ -5,17 +5,18 @@
   tcl,
   tk,
   m4,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netgen";
-  version = "1.5.315";
+  version = "1.5.316";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "netgen";
     tag = finalAttrs.version;
-    hash = "sha256-dXCZm5zVwn23y7DLPSUrTKGMcu/FjdVKsyry59lEt7U=";
+    hash = "sha256-Cw/JZXzkvstfCD3oyWhZ3sWZcXtpGBkZhZIHjq2vQ6Q=";
   };
 
   strictDeps = true;
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "1s|#!/bin/bash|#!${stdenv.shell}|" $out/bin/netgen
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "LVS tool for VLSI circuit netlists";
     mainProgram = "netgen";
