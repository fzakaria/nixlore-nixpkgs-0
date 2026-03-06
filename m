From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima-additional-guestagents: remove unused inputs
Date: Fri, 06 Mar 2026 18:13:38 +0000
Message-ID: <497304.patch.b5a8c1810ff8@nixpkgs.nixlore.dev>
In-Reply-To: <497304@nixpkgs.nixlore.dev>
References: <497304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497304/commits/b5a8c1810ff85c5ee2ca627be1d3cb571c517e75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package requires static linking.
These unused inputs were copied from the original lima package by mistake.

(cherry picked from commit 071a51bf9fe8f61891a88db650534f60b8346880)
---
 pkgs/by-name/li/lima/additional-guestagents.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lima/additional-guestagents.nix b/pkgs/by-name/li/lima/additional-guestagents.nix
index 8f95811f21ac..e114531e9239 100644
--- a/pkgs/by-name/li/lima/additional-guestagents.nix
+++ b/pkgs/by-name/li/lima/additional-guestagents.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   callPackage,
-  apple-sdk_15,
   findutils,
 }:
 
@@ -14,15 +12,12 @@ buildGoModule (finalAttrs: {
   # nixpkgs-update: no auto update
   inherit (callPackage ./source.nix { }) version src vendorHash;
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_15
-  ];
+  env.CGO_ENABLED = "0";
 
   buildPhase =
     let
       makeFlags = [
         "VERSION=v${finalAttrs.version}"
-        "CC=${stdenv.cc.targetPrefix}cc"
       ];
     in
     ''
